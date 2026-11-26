import http from 'k6/http';
import { check, sleep } from 'k6';
import type { Options } from 'k6/options';

const warmup = __ENV.PHASE === 'warmup';
const submissions = warmup ? 1 : 50;
const testcases = 20;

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
  const url = `http://127.0.0.1:${__ENV.API_PORT}/codelearning/online-judge/submissions?secret=${__ENV.WEBHOOK_SECRET}`;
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

  for (const response of http.batch(requests)) {
    check(response, {
      'backend processed the callback': (r) => r.status === 200 && r.json('code') === 1000 && r.json('status') === 204,
    });
  }

  // Twenty tokens refill in 12 seconds. Allow a margin between callback bursts.
  if (!warmup && __ITER < submissions - 1) {
    sleep(13);
  }
}
