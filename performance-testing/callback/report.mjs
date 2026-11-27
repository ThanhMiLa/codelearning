import assert from 'node:assert/strict';
import { metric } from '../e2e/report.mjs';

export const labels = { postgres: 'PostgreSQL progress tracking', redis: 'Redis atomic counters' };

export function quantile(values, probability) {
  assert.ok(values.length > 0 && values.every(Number.isFinite));
  const sorted = [...values].sort((a, b) => a - b);
  const position = (sorted.length - 1) * probability;
  const lower = Math.floor(position);
  return sorted[lower] + (sorted[Math.ceil(position)] - sorted[lower]) * (position - lower);
}

export function validateRun(summary, sqlCounts, measured = 50) {
  for (const [name, expected] of [['http_reqs', measured * 20], ['iterations', measured]]) {
    assert.equal(metric(summary, name).count, expected, `Unexpected ${name} count`);
  }
  assert.equal(metric(summary, 'checks').value, 1);
  assert.equal(metric(summary, 'checks').fails, 0);
  assert.equal(metric(summary, 'checks').passes, measured * 20);
  assert.equal(metric(summary, 'http_req_failed').value, 0);
  for (const entry of Object.values(summary.metrics)) for (const status of Object.values(entry.thresholds ?? {})) {
    assert.equal(typeof status === 'boolean' ? status : status.ok !== true, false, 'All k6 thresholds must pass');
  }
  assert.equal(sqlCounts.trim(), `${measured}|1|${measured + 1}`, 'SQL verdict/output/finalization counts must match');
  assert.ok(metric(summary, 'http_req_duration')['p(95)'] > 0);
  return metric(summary, 'http_req_duration');
}

export function summarizePairs(pairs, expectedPairs = 10) {
  assert.equal(pairs.length, expectedPairs);
  assert.equal(new Set(pairs.map(pair => pair.number)).size, expectedPairs);
  const rows = [...pairs].sort((a, b) => a.number - b.number).map(pair => {
    for (const variant of ['postgres', 'redis']) {
      assert.equal(pair[variant].valid, true);
      assert.ok(pair[variant].latency['p(95)'] > 0);
      assert.deepEqual(pair[variant].conditions, pair.postgres.conditions);
    }
    const postgresP95Ms = pair.postgres.latency['p(95)'];
    const redisP95Ms = pair.redis.latency['p(95)'];
    return { number: pair.number, order: pair.order, postgresP95Ms, redisP95Ms, reductionPercent: (postgresP95Ms - redisP95Ms) / postgresP95Ms * 100 };
  });
  for (const pair of pairs) assert.deepEqual(pair.postgres.conditions, pairs[0].postgres.conditions);
  const reductions = rows.map(row => row.reductionPercent);
  return {
    pairs: rows, pairCount: expectedPairs,
    medianPairedP95ReductionPercent: quantile(reductions, 0.5),
    q1ReductionPercent: quantile(reductions, 0.25), q3ReductionPercent: quantile(reductions, 0.75),
    minimumReductionPercent: Math.min(...reductions), maximumReductionPercent: Math.max(...reductions),
    redisFasterPairs: reductions.filter(value => value > 0).length,
    postgresFirstPairs: pairs.filter(pair => pair.order[0] === 'postgres').length,
    redisFirstPairs: pairs.filter(pair => pair.order[0] === 'redis').length,
    totalMeasuredCallbacksPerImplementation: expectedPairs * pairs[0].postgres.conditions.measuredSubmissions * 20,
  };
}

export function renderReadme(summary, evidenceDirectory, conditions = {}) {
  const f = value => value.toFixed(2);
  const continuous = conditions.pauseBetweenMeasuredBatchesSeconds === 0;
  const protocol = continuous
    ? 'Continuous batches without artificial pauses. IP quota is 1,000,000/minute only in the test images; the rate-limit check stays in the request path. Production configuration is unchanged.'
    : 'Batches are paced with 13-second pauses to preserve the production IP quota.';
  const unthrottledOption = continuous ? ' --unthrottled' : '';
  const measuredCallbacks = summary.totalMeasuredCallbacksPerImplementation * 2;
  const pairCallbacks = summary.totalMeasuredCallbacksPerImplementation / summary.pairCount;
  const concurrentCallbacks = conditions.concurrentCallbacks ?? 20;
  const warmupSubmissions = conditions.warmupSubmissions ?? 1;
  const measuredSubmissions = conditions.measuredSubmissions ?? 50;
  const scope = continuous
    ? 'Local continuous-batch workload; IP quota increased only in the test containers.'
    : 'Local workload with 13-second pauses between measured batches.';
  const rows = summary.pairs.map(pair => `| ${pair.number} | ${f(pair.postgresP95Ms)} | ${f(pair.redisP95Ms)} | ${f(pair.reductionPercent)}% |`).join('\n');
  const images = summary.pairs.map(pair => {
    const folder = `${evidenceDirectory}/pair-${String(pair.number).padStart(2, '0')}`;
    return `<details>\n<summary>Pair ${pair.number} — k6 console screenshots</summary>\n\n**PostgreSQL progress tracking**\n\n![PostgreSQL callback benchmark pair ${pair.number}](${folder}/postgres/measure/console.png)\n\n**Redis atomic counters**\n\n![Redis callback benchmark pair ${pair.number}](${folder}/redis/measure/console.png)\n\n</details>`;
  }).join('\n\n');
  return [
    '# Judge0 Callback Performance',
    '',
    'Replaced per-callback PostgreSQL row locks and COUNT/SUM progress checks with **Redis atomic counters**.',
    '',
    '| Median paired p95 reduction | Pairs favoring Redis | Measured callback checks passed |',
    '|:---:|:---:|:---:|',
    `| **${f(summary.medianPairedP95ReductionPercent)}%** | **${summary.redisFasterPairs} / ${summary.pairCount}** | **${measuredCallbacks.toLocaleString('en-US')} / ${measuredCallbacks.toLocaleString('en-US')}** |`,
    '',
    `Median of the **${summary.pairCount} per-pair percentage reductions**; interquartile range **${f(summary.q1ReductionPercent)}–${f(summary.q3ReductionPercent)}%**.`,
    '',
    `**Workload:** ${pairCallbacks.toLocaleString('en-US')} measured callbacks per implementation per pair, **${concurrentCallbacks} concurrent callbacks**. ${scope}`,
    '',
    '**Validation:** zero HTTP failures; Accepted verdicts, testcase outputs and finalization counters verified in PostgreSQL.',
    '',
    `[Raw evidence and checksums](${evidenceDirectory}/manifest.json) · [Statistics](${evidenceDirectory}/summary.json)`,
    '',
    '<details>',
    `<summary><strong>Full results</strong> — all ${summary.pairCount} comparison pairs</summary>`,
    '',
    '| Pair | PostgreSQL p95 (ms) | Redis p95 (ms) | Reduction |',
    '|---|---:|---:|---:|',
    rows,
    '',
    '</details>',
    '',
    '<details>',
    `<summary><strong>Console evidence</strong> — ${summary.pairCount * 2} original screenshots</summary>`,
    '',
    'Actual console-window screenshots captured immediately after each measured k6 command completed. Open a pair to view both implementations.',
    '',
    images,
    '',
    '</details>',
    '',
    '<details>',
    '<summary><strong>Method</strong> — workload, controls and calculation</summary>',
    '',
    `- Each run measures **${measuredSubmissions} submissions × ${concurrentCallbacks} callbacks**, with ${warmupSubmissions} separate warm-up submission. k6 sends Accepted testcase payloads directly to the backend.`,
    '- Fresh PostgreSQL, Redis and backend per run; the same source snapshot and fixtures for both implementations.',
    `- Order is balanced: **${summary.postgresFirstPairs} pairs start with PostgreSQL**, **${summary.redisFirstPairs} with Redis**.`,
    `- ${protocol}`,
    '- Metric: k6 `http_req_duration`. Calculate `(PostgreSQL p95 − Redis p95) / PostgreSQL p95 × 100` for each pair, then take the median of those percentages.',
    '- Percentiles are calculated per run; no pooled percentile is claimed. Results describe this local callback workload.',
    '',
    '</details>',
    '',
    '## Reproduce',
    '',
    'Docker/Compose, Git and Node.js 22.18+. Windows is required for console screenshots. From the repository root:',
    '',
    '```powershell',
    `node performance-testing/callback/run.mjs --pairs ${summary.pairCount} --screenshots${unthrottledOption}`,
    '```',
    '',
    'Verify the archived results: `node performance-testing/tools/evidence.mjs`.',
    '',
  ].join('\n');
}
