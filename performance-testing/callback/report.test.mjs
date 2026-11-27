import assert from 'node:assert/strict';
import test from 'node:test';
import { metric, quantile, readSamples, renderReadme, summarizeRuns, validateRun } from './report.mjs';
import { renderConsole, renderLatencyChart, latencyBlocks } from '../tools/chart.mjs';

const conditions = { measuredSubmissions: 500, callbacksPerSubmission: 20, concurrentCallbacks: 20, warmupSubmissions: 1, pauseBetweenMeasuredBatchesSeconds: 0, ipQuotaPerMinute: 1000000 };
const run = (implementation, p95) => ({ valid: true, implementation, conditions, latency: { avg: p95, med: p95, 'p(90)': p95, 'p(95)': p95, max: p95 } });

function measuredRun(measured) {
  const samples = Array.from({ length: measured }, (_, index) => ({ phase: 'measure', submission: index + 1, expected: measured, passed: 20, callbacks: 20, durationsMs: Array.from({ length: 20 }, (_, testcase) => index * 20 + testcase + 1) }));
  const values = samples.flatMap(sample => sample.durationsMs);
  const latency = { min: 1, max: values.length, avg: (values.length + 1) / 2, med: quantile(values, 0.5), 'p(90)': quantile(values, 0.9), 'p(95)': quantile(values, 0.95) };
  const metrics = { http_reqs: { count: values.length }, iterations: { count: measured }, checks: { value: 1, passes: values.length, fails: 0, thresholds: { 'rate==1': false } }, http_req_failed: { value: 0 }, http_req_duration: latency };
  return { samples, summary: { metrics }, counts: `${measured}|1|${measured + 1}` };
}

test('reads both supported k6 metric export shapes and rejects missing metrics', () => {
  const values = { 'p(95)': 25 };
  assert.deepEqual(metric({ metrics: { http_req_duration: values } }, 'http_req_duration'), values);
  assert.deepEqual(metric({ metrics: { http_req_duration: { values } } }, 'http_req_duration'), values);
  assert.throws(() => metric({ metrics: {} }, 'http_req_duration'), /Missing k6 metric/);
});

test('recomputes p95 directly from all 10000 callback durations', () => {
  const { samples, summary, counts } = measuredRun(500);
  const latency = validateRun(summary, counts, 500, samples);
  assert.equal(latency['p(95)'], 9500.05);
  assert.notEqual(latency['p(95)'], quantile(samples.map(sample => quantile(sample.durationsMs, 0.95)), 0.5));
});

test('rejects incomplete requests, duplicate submissions, corrupted samples and incorrect SQL counts', () => {
  const { samples, summary, counts } = measuredRun(2);
  validateRun(summary, counts, 2, samples);
  assert.throws(() => validateRun(summary, '2|1|4', 2, samples));
  assert.throws(() => validateRun(summary, counts, 2, samples.slice(1)));
  assert.throws(() => validateRun(summary, counts, 2, [samples[0], samples[0]]));
  assert.throws(() => validateRun(summary, counts, 2, [{ ...samples[0], durationsMs: Array(20).fill(0) }, samples[1]]));
  assert.throws(() => validateRun({ metrics: { ...summary.metrics, http_reqs: { count: 39 } } }, counts, 2, samples));
  assert.throws(() => validateRun({ metrics: { ...summary.metrics, checks: { value: 0.99, passes: 39, fails: 1 } } }, counts, 2, samples));
});

test('extracts measured timing records separately from warm-up', () => {
  const samples = [{ phase: 'warmup', submission: 1 }, { phase: 'measure', submission: 1 }];
  const log = samples.map(sample => `CALLBACK_BATCH ${JSON.stringify(sample)}`).join('\r\n');
  assert.deepEqual(readSamples(log, 'measure'), [samples[1]]);
});

test('compares one run per implementation with direct p95 and records regressions', () => {
  const result = summarizeRuns(run('postgres', 100), run('redis', 80), ['postgres', 'redis']);
  assert.equal(result.callbacksPerImplementation, 10000);
  assert.equal(result.postgresP95Ms, 100);
  assert.equal(result.redisP95Ms, 80);
  assert.equal(result.reductionPercent, 20);
  assert.ok(!('medianPairedP95ReductionPercent' in result));
  assert.equal(summarizeRuns(run('postgres', 100), run('redis', 120), ['redis', 'postgres']).reductionPercent, -20);
});

test('rejects invalid implementations, order and differing comparison conditions', () => {
  assert.throws(() => summarizeRuns(run('redis', 100), run('redis', 80), ['postgres', 'redis']));
  assert.throws(() => summarizeRuns(run('postgres', 100), { ...run('redis', 80), valid: false }, ['postgres', 'redis']));
  assert.throws(() => summarizeRuns(run('postgres', 100), { ...run('redis', 80), conditions: {} }, ['postgres', 'redis']));
  assert.throws(() => summarizeRuns(run('postgres', 100), run('redis', 80), ['postgres', 'postgres']));
});

test('report prioritizes results and evidence with four visible sections and two collapsed sections', () => {
  const postgres = run('postgres', 100), redis = run('redis', 80);
  const summary = summarizeRuns(postgres, redis, ['postgres', 'redis']);
  const manifest = { conditions, results: { postgres, redis }, settings: { localTools: true }, tools: { k6: 'k6 v2.0.0' }, images: { runtime: 'Java21', postgres: 'PostgreSQL15', redis: 'Redis7' }, dockerInfo: { memoryBytes: 1024 ** 3 }, gitRevision: 'revision' };
  const text = renderReadme(summary, 'evidence/run', manifest);
  assert.ok(text.startsWith('# Judge0 Callback Performance Benchmark\n'));
  assert.equal((text.match(/<details>/g) ?? []).length, 2);
  assert.deepEqual([...text.matchAll(/<summary>([^<]+)<\/summary>/g)].map(match => match[1]), [
    'Measurement methodology and calculation formulas', 'Recorded environment',
  ]);
  for (const title of ['Measured results', 'Engineering change', 'Evidence inventory and k6 console output', 'Reproduce and verify']) {
    assert.ok(text.indexOf('## ' + title) < text.indexOf('<details>'));
  }
  const engineering = text.indexOf('## Engineering change');
  for (const filename of ['chart-callback-latency.svg', 'postgres-console.svg', 'redis-console.svg']) {
    assert.ok(text.indexOf(filename) < engineering);
  }
  assert.ok(text.includes('| Implementation | p95 (ms) | Maximum (ms) | Mean (ms) | Callback samples | HTTP failures |'));
  assert.ok(text.includes('| Callback processing | PostgreSQL row locks | Redis atomic counters |'));
  assert.ok(text.includes('100.00 ms to 80.00 ms (20.00% reduction)'));
  assert.ok(text.includes('10,000 callbacks per implementation'));
  assert.ok(text.includes('One local Docker run per implementation'));
  assert.ok(text.includes('--local-tools'));
  assert.ok(!text.includes('median per-pair'));
});

test('console rendering preserves escaped log text', () => {
  const console = renderConsole('CALLBACK_BATCH {}\nhttp_req_duration < 100 & good', 'PostgreSQL');
  assert.ok(console.includes('http_req_duration &lt; 100 &amp; good'));
  assert.ok(!console.includes('CALLBACK_BATCH'));
});

test('latency blocks use every sample in original order, including a final partial block', () => {
  const samples = [{ durationsMs: [3, 1] }, { durationsMs: [2, 4, 10] }];
  assert.deepEqual(latencyBlocks(samples, 2), {
    sampleCount: 5,
    points: [{ index: 0.5, meanMs: 2, count: 2 }, { index: 2.5, meanMs: 3, count: 2 }, { index: 4, meanMs: 10, count: 1 }],
  });
  assert.throws(() => latencyBlocks(samples, 0));
});

test('latency chart has exactly two smooth paths through the block means', () => {
  const chart = renderLatencyChart([{ durationsMs: [3, 1, 2, 4] }], [{ durationsMs: [1, 2, 3, 1] }], 2);
  const paths = [...chart.matchAll(/<path data-series="([^"]+)" data-sample-count="4" data-point-count="2" data-window-size="2" d="([^"]+)"/g)];
  assert.equal(paths.length, 2);
  for (const path of paths) assert.equal((path[2].match(/C/g) ?? []).length, 1);
  assert.ok(paths[0][2].startsWith('M259.67,206.00 C623.00,206.00 623.00,116.00 986.33,116.00'));
  assert.ok(chart.includes('Mean callback latency (ms)'));
  assert.ok(chart.includes('Separate runs aligned by sample index'));
  assert.throws(() => renderLatencyChart([{ durationsMs: [1, 2] }], [{ durationsMs: [1] }], 1));
});
