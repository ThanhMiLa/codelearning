import http from 'k6/http';
import { check } from 'k6';
import exec from 'k6/execution';
import { Counter, Rate, Trend } from 'k6/metrics';
import { WebSocket } from 'k6/websockets';
import type { Options } from 'k6/options';
import { decodeSockJs, encodeFrame, StompDecoder, VerdictTracker } from './protocol.ts';
import type { FinalVerdict, VerdictMessage } from './protocol.ts';

interface Config {
  baseUrl: string;
  origin: string;
  username: string;
  password: string;
  userId: number;
  problemId: number;
  languageId: number;
  sourceCode: string;
  testcases: number;
  iterations: number;
  intervalMs: number;
  timeoutMs: number;
  setupTimeoutMs: number;
  phase: string;
}

const config: Config = JSON.parse(open('/config/benchmark.json'));
const timeToVerdict = new Trend('e2e_time_to_verdict', true);
const submitResponseTime = new Trend('submit_response_time', true);
const attempts = new Counter('submission_attempts');
const completed = new Counter('submission_completed');
const failures = new Counter('submission_failures');
const timeouts = new Counter('submission_timeouts');
const successful = new Rate('submission_success');

export const options: Options = {
  scenarios: { submissions: { executor: 'shared-iterations', vus: 1, iterations: config.iterations, maxDuration: `${Math.ceil(config.iterations * (config.timeoutMs + config.setupTimeoutMs + config.intervalMs) / 1000) + 120}s` } },
  summaryTrendStats: ['min', 'avg', 'med', 'p(90)', 'p(95)', 'max', 'count'],
  systemTags: ['name', 'method', 'status', 'scenario', 'expected_response'],
  thresholds: {
    checks: ['rate==1'],
    http_req_failed: ['rate==0'],
    submission_attempts: [`count==${config.iterations}`],
    submission_completed: [`count==${config.iterations}`],
    submission_failures: ['count==0'],
    submission_timeouts: ['count==0'],
    submission_success: ['rate==1'],
    e2e_time_to_verdict: ['p(95)>0'],
  },
};

function login(username: string): { token: string; userId: number } {
  const response = http.post(`${config.baseUrl}/auth/login`, JSON.stringify({ username, password: config.password }), {
    headers: { 'Content-Type': 'application/json', Origin: config.origin },
    tags: { name: 'login' }, timeout: '15s',
  });
  if (response.status !== 200 || response.json('code') !== 1000) throw new Error(`Login failed with HTTP ${response.status}`);
  const token = response.cookies.access_token?.[0]?.value;
  const userId = response.json('result.id');
  if (typeof token !== 'string' || typeof userId !== 'number') throw new Error('Login did not set an access-token cookie and user ID');
  return { token, userId };
}

export function setup(): void {
  const anonymous = new http.CookieJar();
  const unauthorized = http.post(`${config.baseUrl}/online-judge/submissions`, JSON.stringify({
    problemId: config.problemId, languageId: config.languageId, sourceCode: config.sourceCode,
  }), { jar: anonymous, headers: { 'Content-Type': 'application/json' }, responseCallback: http.expectedStatuses(401), tags: { name: 'security_unauthenticated' } });
  if (!check(unauthorized, { 'submit requires authentication': response => response.status === 401 })) throw new Error('Unauthenticated submit was not rejected');
  const badWebhook = http.put(`${config.baseUrl}/online-judge/submissions?secret=deliberately-invalid`, JSON.stringify({ token: 'not-a-real-token', status: { id: 3 } }), {
    jar: anonymous, headers: { 'Content-Type': 'application/json' }, responseCallback: http.expectedStatuses(401), tags: { name: 'security_webhook' },
  });
  if (!check(badWebhook, { 'webhook rejects an incorrect secret': response => response.status === 401 })) throw new Error('Invalid webhook secret was not rejected');
  const viewer = login('e2e_viewer');
  const forbidden = http.post(`${config.baseUrl}/online-judge/submissions`, JSON.stringify({
    problemId: config.problemId, languageId: config.languageId, sourceCode: config.sourceCode,
  }), {
    jar: anonymous, headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${viewer.token}` },
    responseCallback: http.expectedStatuses(403), tags: { name: 'security_permission' },
  });
  if (!check(forbidden, { 'submit requires OJ_PROBLEM_SUBMIT': response => response.status === 403 })) throw new Error('Submit permission was not enforced');
}

export default async function (): Promise<void> {
  const iterationStartedAt = Date.now();
  let submittedAt: number | null = null;
  let submissionId: number | null = null;
  let result: FinalVerdict | null = null;
  let errorMessage = '';
  let timedOut = false;
  let socket: WebSocket | null = null;
  failures.add(0);
  timeouts.add(0);
  attempts.add(0);
  completed.add(0);
  try {
    const auth = login(config.username);
    if (auth.userId !== config.userId) throw new Error('Unexpected benchmark account ID');
    const topic = `/topic/submissions/${auth.userId}`;
    const probe = `${config.phase}-${__VU}-${__ITER}-${Date.now()}`;
    const tracker = new VerdictTracker();
    const decoder = new StompDecoder();
    let timer: ReturnType<typeof setTimeout>;
    let probeTimer: ReturnType<typeof setInterval> | undefined;
    let connected = false;
    let finished = false;
    let resolveReady: () => void;
    let rejectReady: (error: Error) => void;
    const ready = new Promise<void>((resolve, reject) => { resolveReady = resolve; rejectReady = reject; });
    let resolveVerdict: (value: FinalVerdict) => void;
    let rejectVerdict: (error: Error) => void;
    const verdict = new Promise<FinalVerdict>((resolve, reject) => { resolveVerdict = resolve; rejectVerdict = reject; });
    // A socket error may precede awaiting the verdict promise.
    void verdict.catch(() => undefined);
    const send = (command: string, headers: Record<string, string>, body = '') => socket!.send(JSON.stringify([encodeFrame(command, headers, body)]));
    const stopTimers = () => { clearTimeout(timer); if (probeTimer !== undefined) clearInterval(probeTimer); };
    const failSocket = (message: string) => {
      if (finished) return;
      finished = true;
      stopTimers();
      rejectReady(new Error(message));
      rejectVerdict(new Error(message));
    };
    const finishVerdict = (message: FinalVerdict | null) => {
      if (!message || finished) return;
      finished = true;
      stopTimers();
      resolveVerdict(message);
    };
    const wsUrl = config.baseUrl.replace(/^http/, 'ws') + `/ws/000/${probe.replace(/[^a-zA-Z0-9]/g, '')}/websocket`;
    socket = new WebSocket(wsUrl, null, { headers: { Origin: config.origin, Cookie: `access_token=${auth.token}` }, tags: { name: 'submission_events' } });
    timer = setTimeout(() => failSocket('WebSocket subscription readiness timed out'), config.setupTimeoutMs);
    socket.onmessage = event => {
      const receivedAt = Date.now();
      try {
        if (!event || typeof event.data !== 'string') throw new Error('Expected a text SockJS packet');
        const packet = decodeSockJs(event.data);
        if (packet.opened) send('CONNECT', { 'accept-version': '1.2', host: 'backend', 'heart-beat': '0,0', Authorization: `Bearer ${auth.token}` });
        for (const text of packet.messages) {
          for (const frame of decoder.push(text)) {
            if (frame.command === 'CONNECTED') {
              send('SUBSCRIBE', { id: 'submission-events', destination: topic, ack: 'auto' });
              const sendProbe = () => send('SEND', { destination: topic, 'content-type': 'application/json' }, JSON.stringify({ benchmarkProbe: probe }));
              sendProbe();
              probeTimer = setInterval(sendProbe, 200);
            } else if (frame.command === 'ERROR') {
              throw new Error(`STOMP error: ${frame.headers.message ?? 'unknown'}`);
            } else if (frame.command === 'MESSAGE') {
              const message = JSON.parse(frame.body);
              if (message.benchmarkProbe === probe && !connected) {
                connected = true;
                stopTimers();
                resolveReady();
              } else if (submittedAt !== null) {
                finishVerdict(tracker.observe(message as VerdictMessage, receivedAt));
              }
            }
          }
        }
      } catch (error) { failSocket(error instanceof Error ? error.message : 'Invalid WebSocket message'); }
    };
    socket.onerror = () => failSocket('WebSocket connection error');
    socket.onclose = () => failSocket('WebSocket closed before the final verdict');
    try {
      await ready;
      attempts.add(1);
      submittedAt = Date.now();
      timer = setTimeout(() => { timedOut = true; failSocket('Final verdict timed out'); }, config.timeoutMs);
      const response = await http.asyncRequest('POST', `${config.baseUrl}/online-judge/submissions`, JSON.stringify({
        problemId: config.problemId, languageId: config.languageId, sourceCode: config.sourceCode,
      }), { headers: { 'Content-Type': 'application/json', Cookie: `access_token=${auth.token}`, Origin: config.origin }, tags: { name: 'submit' }, timeout: `${config.timeoutMs}ms` });
      submitResponseTime.add(Date.now() - submittedAt);
      if (response.status !== 200) {
        if (response.status === 0 && Date.now() - submittedAt >= config.timeoutMs) timedOut = true;
        throw new Error(`Submit failed with HTTP ${response.status}`);
      }
      if (response.json('code') !== 1000) throw new Error('Submit API returned a failure code');
      const id = response.json('result.submissionId');
      if (typeof id !== 'number') throw new Error('Submit response has no submission ID');
      submissionId = id;
      finishVerdict(tracker.identify(id));
      result = await verdict;
      timeToVerdict.add(result.receivedAt - submittedAt);
      completed.add(1);
      if (result.overallVerdict !== 'ACCEPTED' || result.processedTestcases !== config.testcases || result.totalTestcases !== config.testcases) {
        throw new Error(`Unexpected final result: ${result.overallVerdict}, ${result.processedTestcases}/${result.totalTestcases} testcases`);
      }
    } finally {
      finished = true;
      stopTimers();
      socket.close();
    }
  } catch (error) {
    errorMessage = error instanceof Error ? error.message : 'Submission failed';
    failures.add(1);
    if (timedOut) timeouts.add(1);
  }
  successful.add(errorMessage === '');
  check(errorMessage, { 'submission received its correct final verdict': value => value === '' });
  console.log('E2E_RESULT ' + JSON.stringify({
    phase: config.phase, iteration: __ITER, submissionId, verdict: result?.overallVerdict ?? null,
    timeToVerdictMs: result && submittedAt !== null ? result.receivedAt - submittedAt : null,
    success: errorMessage === '', timeout: timedOut, error: errorMessage || null,
  }));
  if (errorMessage) exec.test.abort(`E2E benchmark failed: ${errorMessage}`);
  const remaining = config.intervalMs - (Date.now() - iterationStartedAt);
  if (remaining > 0) await new Promise<void>(resolve => setTimeout(resolve, remaining));
}
