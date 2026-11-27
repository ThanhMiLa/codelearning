import assert from 'node:assert/strict';
import test from 'node:test';
import { quantile, renderReadme, summarizePairs, validateRun } from './report.mjs';

const conditions = { measuredSubmissions: 50, sourceHash: 'same' };
const run = p95 => ({ valid: true, conditions, latency: { 'p(95)': p95 } });
const pairs = Array.from({ length: 10 }, (_, index) => ({ number: index + 1, order: index < 5 ? ['postgres', 'redis'] : ['redis', 'postgres'], postgres: run(100), redis: run(index === 9 ? 200 : 80) }));

test('reports the median paired reduction and retains slower results', () => {
  const summary = summarizePairs(pairs);
  assert.equal(summary.medianPairedP95ReductionPercent, 20);
  assert.equal(summary.redisFasterPairs, 9);
  assert.equal(summary.minimumReductionPercent, -100);
  assert.equal(summary.postgresFirstPairs, 5);
  assert.equal(summary.redisFirstPairs, 5);
  assert.equal(summary.totalMeasuredCallbacksPerImplementation, 10000);
  assert.equal(summary.pairs.length, 10);
});

test('refuses incomplete, duplicate, invalid or differently configured pairs', () => {
  assert.throws(() => summarizePairs(pairs.slice(1)));
  assert.throws(() => summarizePairs([...pairs.slice(1), pairs[1]]));
  assert.throws(() => summarizePairs([{ ...pairs[0], redis: { ...run(80), valid: false } }, ...pairs.slice(1)]));
  assert.throws(() => summarizePairs([{ ...pairs[0], redis: { ...run(80), conditions: {} } }, ...pairs.slice(1)]));
  assert.throws(() => summarizePairs([{ ...pairs[0], postgres: { ...run(100), conditions: {} }, redis: { ...run(80), conditions: {} } }, ...pairs.slice(1)]));
});

test('interpolates even-sized medians and quartiles without mutating samples', () => {
  const values = [4, 1, 3, 2];
  assert.equal(quantile(values, 0.5), 2.5);
  assert.equal(quantile(values, 0.25), 1.75);
  assert.deepEqual(values, [4, 1, 3, 2]);
});

test('rejects incomplete HTTP checks or incorrect SQL finalization counts', () => {
  const metrics = { http_reqs: { count: 1000 }, iterations: { count: 50 }, checks: { value: 1, passes: 1000, fails: 0, thresholds: { 'rate==1': false } }, http_req_failed: { value: 0 }, http_req_duration: { 'p(95)': 100 } };
  validateRun({ metrics }, '50|1|51');
  assert.throws(() => validateRun({ metrics }, '50|1|52'));
  assert.throws(() => validateRun({ metrics: { ...metrics, checks: { value: 0.99, passes: 990, fails: 10 } } }, '50|1|51'));
  assert.throws(() => validateRun({ metrics: { ...metrics, http_reqs: { count: 999 } } }, '50|1|51'));
});

test('report keeps results and methodology visible and includes screenshots for every pair', () => {
  const text = renderReadme(summarizePairs(pairs), 'evidence/campaign');
  assert.ok(text.indexOf('## Results by comparison pair') < text.indexOf('<details>'));
  assert.ok(text.indexOf('## Methodology') > text.lastIndexOf('</details>'));
  assert.equal([...text.matchAll(/<summary>Pair \d+ — k6 console screenshots<\/summary>/g)].length, 10);
  assert.equal([...text.matchAll(/!\[/g)].length, 20);
  assert.ok(!/\bOLD\b|\bNEW\b|end-to-end|E2E/.test(text));
  assert.ok(text.includes('PostgreSQL progress tracking'));
  assert.ok(text.includes('Redis atomic counters'));
});

test('continuous-batch documentation states the benchmark-only quota and exact reproduction mode', () => {
  const text = renderReadme(summarizePairs(pairs), 'evidence/campaign', { pauseBetweenMeasuredBatchesSeconds: 0, ipQuotaPerMinute: 1000000 });
  assert.ok(text.includes('1,000,000/minute'));
  assert.ok(text.includes('--unthrottled'));
  assert.ok(text.includes('Production configuration is unchanged'));
  assert.ok(!text.includes('13-second pauses'));
});
