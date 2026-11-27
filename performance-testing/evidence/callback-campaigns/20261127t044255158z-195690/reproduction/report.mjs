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
    ? 'Continuous batches, with no artificial pauses. IP quota is raised to 1,000,000/minute only in the isolated benchmark images; the rate-limit check remains in the request path. Production configuration is unchanged.'
    : 'Batches are paced with 13-second pauses to preserve the production IP quota.';
  const unthrottledOption = continuous ? ' --unthrottled' : '';
  const rows = summary.pairs.map(pair => `| ${pair.number} | ${f(pair.postgresP95Ms)} | ${f(pair.redisP95Ms)} | ${f(pair.reductionPercent)}% |`).join('\n');
  const images = summary.pairs.map(pair => {
    const folder = `${evidenceDirectory}/pair-${String(pair.number).padStart(2, '0')}`;
    return `<details>\n<summary>Pair ${pair.number} — k6 console screenshots</summary>\n\n**PostgreSQL progress tracking**\n\n![PostgreSQL callback benchmark pair ${pair.number}](${folder}/postgres/measure/console.png)\n\n**Redis atomic counters**\n\n![Redis callback benchmark pair ${pair.number}](${folder}/redis/measure/console.png)\n\n</details>`;
  }).join('\n\n');
  return `# Judge0 Callback Benchmark\n\nReplaced transactional PostgreSQL row locking and COUNT/SUM progress queries with **Redis atomic counters**.\n\n**Median paired p95 reduction: ${f(summary.medianPairedP95ReductionPercent)}%** across ${summary.pairCount} local comparison pairs; Redis was faster in ${summary.redisFasterPairs}/${summary.pairCount}. Interquartile range: ${f(summary.q1ReductionPercent)}–${f(summary.q3ReductionPercent)}%.\n\n| Pair | PostgreSQL p95 (ms) | Redis p95 (ms) | Reduction |\n|---|---:|---:|---:|\n${rows}\n\nEach run: 50 measured submissions × 20 concurrent callbacks = **1,000 callback samples**, plus a separate warm-up. Fresh PostgreSQL/Redis/backend per run; identical source snapshot and fixtures. Five pairs start with each implementation. All 20,000 measured callback checks and SQL verdict/output checks passed. These are local callback-latency results.\n\n${protocol}\n\n## Console evidence\n\nActual console-window screenshots captured immediately after each measured k6 command completed. [Raw exports, conditions and checksums](${evidenceDirectory}/manifest.json) · [Full statistics](${evidenceDirectory}/summary.json).\n\n${images}\n\n## Reproduce\n\nRequires Docker/Compose, Git and Node.js 22.18+. From the repository root:\n\n\`\`\`powershell\nnode perfomance-testing/callback/run.mjs --pairs 10 --screenshots${unthrottledOption}\n\`\`\`\n\nWindows console capture is used for these screenshots. The callback metric is k6 \`http_req_duration\`; the reported reduction is the median of the ten per-pair p95 percentage reductions.\n`;
}
