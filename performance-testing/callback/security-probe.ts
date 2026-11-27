import http from 'k6/http';
import { check } from 'k6';
import type { Options } from 'k6/options';

const config = JSON.parse(open(__ENV.BENCH_CONFIG_FILE)) as { baseUrl: string };

export const options: Options = {
  vus: 1,
  iterations: 1,
  systemTags: ['name', 'method', 'status', 'expected_response'],
  thresholds: { checks: ['rate==1'], http_req_failed: ['rate==0'] },
};

export default function (): void {
  const response = http.put(`${config.baseUrl}/online-judge/submissions?secret=invalid-benchmark-secret`, JSON.stringify({
    token: 'callback-0-1', status: { id: 3, description: 'Accepted' }, time: '0.010', memory: 1024, stdout: 'NDI=',
  }), {
    headers: { 'Content-Type': 'application/json' },
    redirects: 0,
    tags: { name: 'incorrect_webhook_secret' },
    responseCallback: http.expectedStatuses(401),
  });
  check(response, { 'incorrect webhook secret is rejected': value => value.status === 401 });
}
