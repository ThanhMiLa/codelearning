import http from 'k6/http';
import { check, sleep } from 'k6';
import exec from 'k6/execution';
import type { Options } from 'k6/options';

const warmup = __ENV.PHASE === 'warmup';
const submissions = warmup ? 1 : Number(__ENV.MEASURED_SUBMISSIONS || 500);
const testcases = 20;
const pauseSeconds = Number(__ENV.PAUSE_SECONDS ?? 0);
const config = __ENV.BENCH_CONFIG_FILE
  ? JSON.parse(open(__ENV.BENCH_CONFIG_FILE)) as { baseUrl: string; webhookSecret: string }
  : { baseUrl: `http://127.0.0.1:${__ENV.API_PORT}/codelearning`, webhookSecret: __ENV.WEBHOOK_SECRET };

export const options: Options = {
  scenarios: {
    callbacks: {
      executor: 'shared-iterations',
      vus: 1,
      iterations: submissions,
      maxDuration: '20m',
    },
  },
  batch: testcases,
  batchPerHost: testcases,
  systemTags: ['name', 'method', 'status', 'scenario', 'expected_response'],
  thresholds: {
    checks: ['rate==1'],
    http_req_failed: ['rate==0'],
    http_reqs: [`count==${submissions * testcases}`],
  },
};

export default function (): void {
  const group = warmup ? 0 : __ITER + 1;
  const url = `${config.baseUrl}/online-judge/submissions?secret=${config.webhookSecret}`;
  const requests = Array.from({ length: testcases }, (_, index) => ({
    method: 'PUT',
    url,
    body: JSON.stringify({
      token: `callback-${group}-${index + 1}`,
      status: { id: 3, description: 'Accepted' },
      time: '0.010',
      memory: 1024,
      stdout: 'NDI=',
    }),
    params: {
      redirects: 0,
      headers: { 'Content-Type': 'application/json' },
      tags: { name: 'judge0_callback' },
    },
  }));

  let passed = 0;
  const responses = http.batch(requests);
  for (const response of responses) {
    const success = check(response, {
      'backend processed the callback': (r) => r.status === 200 && r.json('code') === 1000 && r.json('status') === 204,
    });
    if (success) passed++;
  }
  console.log(`CALLBACK_BATCH ${JSON.stringify({ phase: warmup ? 'warmup' : 'measure', submission: __ITER + 1, expected: submissions, passed, callbacks: testcases, durationsMs: responses.map(response => response.timings.duration) })}`);
  if (passed !== testcases) exec.test.abort('Callback batch failed validation; this run is invalid');

  if (!warmup && __ITER < submissions - 1 && pauseSeconds > 0) {
    sleep(pauseSeconds);
  }
}
