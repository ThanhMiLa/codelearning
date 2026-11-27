import assert from 'node:assert/strict';

export const labels = { postgres: 'PostgreSQL row locks', redis: 'Redis atomic counters' };

export function metric(summary, name) {
  const entry = summary.metrics?.[name];
  if (!entry) throw new Error(`Missing k6 metric: ${name}`);
  return entry.values ?? entry;
}

export function quantile(values, probability) {
  assert.ok(values.length > 0 && values.every(Number.isFinite));
  const sorted = [...values].sort((a, b) => a - b);
  const position = (sorted.length - 1) * probability;
  const lower = Math.floor(position);
  return sorted[lower] + (sorted[Math.ceil(position)] - sorted[lower]) * (position - lower);
}

export function readSamples(output, phase) {
  return [...output.matchAll(/^CALLBACK_BATCH (\{[^\r\n]+\})/gm)]
    .map(match => JSON.parse(match[1])).filter(sample => sample.phase === phase);
}

export function validateRun(summary, sqlCounts, measured = 500, samples) {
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
  assert.equal(samples.length, measured, 'One timing record is required per measured submission');
  const durations = samples.flatMap((sample, index) => {
    assert.equal(sample.phase, 'measure');
    assert.equal(sample.submission, index + 1, 'Measured submission IDs must be unique and consecutive');
    assert.equal(sample.expected, measured);
    assert.equal(sample.passed, 20);
    assert.equal(sample.callbacks, 20);
    assert.equal(sample.durationsMs.length, 20);
    assert.ok(sample.durationsMs.every(value => Number.isFinite(value) && value >= 0));
    return sample.durationsMs;
  });
  const latency = metric(summary, 'http_req_duration');
  const expected = {
    min: Math.min(...durations), max: Math.max(...durations),
    avg: durations.reduce((sum, value) => sum + value, 0) / durations.length,
    med: quantile(durations, 0.5), 'p(90)': quantile(durations, 0.9), 'p(95)': quantile(durations, 0.95),
  };
  for (const [name, value] of Object.entries(expected)) {
    assert.ok(Number.isFinite(latency[name]) && Math.abs(latency[name] - value) < 1e-6, `${name} must match individual callback durations`);
  }
  assert.ok(latency['p(95)'] > 0);
  return latency;
}

export function summarizeRuns(postgres, redis, order) {
  assert.equal(postgres.valid, true);
  assert.equal(redis.valid, true);
  assert.equal(postgres.implementation, 'postgres');
  assert.equal(redis.implementation, 'redis');
  assert.deepEqual(redis.conditions, postgres.conditions);
  assert.deepEqual([...order].sort(), ['postgres', 'redis']);
  const postgresP95Ms = postgres.latency['p(95)'];
  const redisP95Ms = redis.latency['p(95)'];
  assert.ok(Number.isFinite(postgresP95Ms) && postgresP95Ms > 0);
  assert.ok(Number.isFinite(redisP95Ms) && redisP95Ms > 0);
  return {
    metric: 'http_req_duration', aggregation: 'p95 of all measured callbacks in one run per implementation',
    callbacksPerImplementation: postgres.conditions.measuredSubmissions * postgres.conditions.callbacksPerSubmission,
    order, postgresP95Ms, redisP95Ms, reductionPercent: (postgresP95Ms - redisP95Ms) / postgresP95Ms * 100,
  };
}

export function renderReadme(summary, evidenceDirectory, manifest) {
  const f = value => value.toFixed(2);
  const n = value => value.toLocaleString('en-US');
  const c = manifest.conditions;
  const order = summary.order.map(variant => labels[variant]).join(' → ');
  const localOption = manifest.settings.localTools ? ' --local-tools' : '';
  const reverseOption = manifest.settings.reverse ? ' --reverse' : '';
  const command = `node performance-testing/callback/run.mjs${localOption}${reverseOption}`;
  const artifacts = [
    ['Individual callback durations', 'samples.json'], ['k6 summary', 'k6.json'],
    ['Console log', 'k6.txt'], ['Database checks', 'verify.txt'],
  ];
  return `# Judge0 Callback Performance Benchmark

**Redis atomic counters cut judge-callback p95 latency from ${f(summary.postgresP95Ms)} ms to ${f(summary.redisP95Ms)} ms (${f(summary.reductionPercent)}% reduction), measured over ${n(summary.callbacksPerImplementation)} callbacks per implementation.**

## Measured results

| Implementation | p95 (ms) | Maximum (ms) | Mean (ms) | Callback samples | HTTP failures |
|---|---:|---:|---:|---:|---:|
${['postgres', 'redis'].map(variant => {
    const latency = manifest.results[variant].latency;
    return `| ${labels[variant]} | **${f(latency['p(95)'])}** | ${f(latency.max)} | ${f(latency.avg)} | ${n(summary.callbacksPerImplementation)} | 0 |`;
  }).join('\n')}

![Smooth PostgreSQL and Redis mean-latency curves in consecutive 100-callback blocks](${evidenceDirectory}/chart-callback-latency.svg)

Curves smoothly connect 100-callback block means across all ${n(summary.callbacksPerImplementation)} samples, aligned by submission/testcase index. P95 uses individual durations.

One local Docker run per implementation used ${n(c.measuredSubmissions)} submissions × ${c.callbacksPerSubmission} concurrent callbacks after a separate warm-up. Execution order was ${order}. Results may vary with host load, warm-up and order. Tables round JSON values to two decimals, while console formatting may differ.

## Evidence inventory and k6 console output

Console images are rendered from the original logs.

| PostgreSQL row locks | Redis atomic counters |
|---|---|
| ![PostgreSQL k6 console summary](${evidenceDirectory}/postgres-console.svg) | ![Redis k6 console summary](${evidenceDirectory}/redis-console.svg) |

| Evidence | PostgreSQL | Redis |
|---|---|---|
${artifacts.map(([name, filename]) => `| ${name} | [Open](${evidenceDirectory}/pair-01/postgres/measure/${filename}) | [Open](${evidenceDirectory}/pair-01/redis/measure/${filename}) |`).join('\n')}

[Comparison](${evidenceDirectory}/summary.json) · [Manifest and checksums](${evidenceDirectory}/manifest.json)

## Engineering change

| Callback processing | PostgreSQL row locks | Redis atomic counters |
|---|---|---|
| Progress tracking | COUNT/SUM on detail rows per callback | INCR on a per-submission counter |
| Coordination | Parent-row lock held during the callback transaction | Atomic counter increment |
| Final verdict | Aggregate when the testcase count completes | Aggregate when the counter completes |
| Counter cleanup | — | Delete on completion, one-hour TTL while in progress |

Both implementations save testcase results to PostgreSQL and send WebSocket updates. The improvement covers transaction scope and progress counting together. Measuring lock-wait time separately would identify its contribution.

[Redis implementation](../backend/src/main/java/com/thanhmila/codelearning/service/oj/OjSubmissionService.java) · [PostgreSQL baseline](callback/old.patch)

## Reproduce and verify

Use Docker with Compose, Git and Node.js 22.18+.${manifest.settings.localTools ? ' The recorded run also uses local Java 21, Maven and k6 2.0.0.' : ''} Run from the repository root.

~~~sh
${command}
~~~

| Option | Purpose |
|---|---|
| \`--smoke\` | Short setup check |
| \`--reverse\` | Reverse implementation order |
| \`--resume <run-id>\` | Resume a saved run in the same tool mode |

Validate scripts, archived measurements, checksums and images.

~~~sh
npm ci --prefix performance-testing
npm test --prefix performance-testing
npm run typecheck --prefix performance-testing
npm run evidence:verify --prefix performance-testing
npm run chart --prefix performance-testing
~~~

<details>
<summary>Measurement methodology and calculation formulas</summary>

| Condition | Configuration |
|---|---|
| Metric | k6 \`http_req_duration\`, in ms |
| Workload | ${n(c.measuredSubmissions)} submissions × ${c.callbacksPerSubmission} callbacks per implementation |
| Load generation | One VU sends ${c.concurrentCallbacks} callbacks for one submission in parallel, waits for all responses, then starts the next batch |
| Measured runs | One per implementation, ${order} |
| Warm-up | ${c.warmupSubmissions} separate submission, ${c.callbacksPerSubmission} callbacks per implementation |
| Pauses between measured batches | ${c.pauseBetweenMeasuredBatchesSeconds} seconds |
| IP quota | ${n(c.ipQuotaPerMinute)} requests/minute in benchmark images, with the rate-limit check retained |
| Callback payload | Predefined Accepted testcase results sent by k6 |

Each implementation uses fresh containers, the same backend source and the same fixtures. The metric covers sending, waiting and receiving. DNS lookup and initial connection setup have separate k6 metrics.

Sort all ${n(summary.callbacksPerImplementation)} measured durations into zero-indexed \`d\`. Calculate p95 by linear interpolation.

~~~text
position = (sample_count − 1) × 0.95
lower = floor(position)
upper = ceil(position)
p95 = d[lower] + (d[upper] − d[lower]) × (position − lower)
reduction (%) = (PostgreSQL p95 − Redis p95) / PostgreSQL p95 × 100
~~~

Verification recomputes p95 from saved callback samples and compares it with k6. Warm-up samples are stored separately. Quota tests cover the application's ${n(100)} requests/minute setting and the benchmark's ${n(c.ipQuotaPerMinute)} requests/minute setting.

[Callback script](callback/callback.ts) · [Calculation and verification](callback/report.mjs)

</details>

<details>
<summary>Recorded environment</summary>

| Component | Recorded configuration |
|---|---|
| Started (UTC) | ${manifest.startedAt} |
| Finished (UTC) | ${manifest.finishedAt} |
| Docker server | ${manifest.dockerInfo.os}, ${manifest.dockerInfo.architecture}, Docker ${manifest.dockerInfo.version} |
| Docker CPU resources | ${manifest.dockerInfo.cpus} logical CPUs |
| Docker memory | ${n(manifest.dockerInfo.memoryBytes)} bytes (${(manifest.dockerInfo.memoryBytes / 1024 ** 3).toFixed(2)} GiB) |
| Backend | Java 21, Spring Boot 3.5.7, production profile |
| Runtime image | \`${manifest.images.runtime}\` |
| Database and cache | \`${manifest.images.postgres}\`, \`${manifest.images.redis}\` |
| Load generator | ${manifest.settings.localTools ? manifest.tools.k6 : manifest.images.k6} |
| Build and load generation | ${manifest.settings.localTools ? 'Local Java/Maven and k6, backend/database/cache in Docker' : 'Docker containers'} |
| Backend source revision | \`${manifest.gitRevision}\` |

Docker resources are shared across services. Image IDs, source hashes and execution conditions are recorded in the manifest.

</details>
`;
}
