# Judge0 Callback Performance Benchmark

**Redis atomic counters cut judge-callback p95 latency from 46.00 ms to 21.15 ms (54.02% reduction), measured over 10,000 callbacks per implementation.**

## Measured results

| Implementation | p95 (ms) | Maximum (ms) | Mean (ms) | Callback samples | HTTP failures |
|---|---:|---:|---:|---:|---:|
| PostgreSQL row locks | **46.00** | 248.16 | 22.24 | 10,000 | 0 |
| Redis atomic counters | **21.15** | 74.44 | 10.36 | 10,000 | 0 |

![Smooth PostgreSQL and Redis mean-latency curves in consecutive 100-callback blocks](evidence/callback/20261127t093005015z-8413a8/chart-callback-latency.svg)

Curves smoothly connect 100-callback block means across all 10,000 samples, aligned by submission/testcase index. P95 uses individual durations.

One local Docker run per implementation used 500 submissions × 20 concurrent callbacks after a separate warm-up. Execution order was PostgreSQL row locks → Redis atomic counters. Results may vary with host load, warm-up and order. Tables round JSON values to two decimals, while console formatting may differ.

## Evidence inventory and k6 console output

Console images are rendered from the original logs.

| PostgreSQL row locks | Redis atomic counters |
|---|---|
| ![PostgreSQL k6 console summary](evidence/callback/20261127t093005015z-8413a8/postgres-console.svg) | ![Redis k6 console summary](evidence/callback/20261127t093005015z-8413a8/redis-console.svg) |

| Evidence | PostgreSQL | Redis |
|---|---|---|
| Individual callback durations | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/postgres/measure/samples.json) | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/redis/measure/samples.json) |
| k6 summary | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/postgres/measure/k6.json) | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/redis/measure/k6.json) |
| Console log | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/postgres/measure/k6.txt) | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/redis/measure/k6.txt) |
| Database checks | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/postgres/measure/verify.txt) | [Open](evidence/callback/20261127t093005015z-8413a8/pair-01/redis/measure/verify.txt) |

[Comparison](evidence/callback/20261127t093005015z-8413a8/summary.json) · [Manifest and checksums](evidence/callback/20261127t093005015z-8413a8/manifest.json)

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

Use Docker with Compose, Git and Node.js 22.18+. The recorded run also uses local Java 21, Maven and k6 2.0.0. Run from the repository root.

~~~sh
node performance-testing/callback/run.mjs --local-tools
~~~

| Option | Purpose |
|---|---|
| `--smoke` | Short setup check |
| `--reverse` | Reverse implementation order |
| `--resume <run-id>` | Resume a saved run in the same tool mode |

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
| Metric | k6 `http_req_duration`, in ms |
| Workload | 500 submissions × 20 callbacks per implementation |
| Load generation | One VU sends 20 callbacks for one submission in parallel, waits for all responses, then starts the next batch |
| Measured runs | One per implementation, PostgreSQL row locks → Redis atomic counters |
| Warm-up | 1 separate submission, 20 callbacks per implementation |
| Pauses between measured batches | 0 seconds |
| IP quota | 1,000,000 requests/minute in benchmark images, with the rate-limit check retained |
| Callback payload | Predefined Accepted testcase results sent by k6 |

Each implementation uses fresh containers, the same backend source and the same fixtures. The metric covers sending, waiting and receiving. DNS lookup and initial connection setup have separate k6 metrics.

Sort all 10,000 measured durations into zero-indexed `d`. Calculate p95 by linear interpolation.

~~~text
position = (sample_count − 1) × 0.95
lower = floor(position)
upper = ceil(position)
p95 = d[lower] + (d[upper] − d[lower]) × (position − lower)
reduction (%) = (PostgreSQL p95 − Redis p95) / PostgreSQL p95 × 100
~~~

Verification recomputes p95 from saved callback samples and compares it with k6. Warm-up samples are stored separately. Quota tests cover the application's 100 requests/minute setting and the benchmark's 1,000,000 requests/minute setting.

[Callback script](callback/callback.ts) · [Calculation and verification](callback/report.mjs)

</details>

<details>
<summary>Recorded environment</summary>

| Component | Recorded configuration |
|---|---|
| Started (UTC) | 2026-11-27T09:30:06.383Z |
| Finished (UTC) | 2026-11-27T09:31:56.349Z |
| Docker server | linux, aarch64, Docker 29.5.3 |
| Docker CPU resources | 10 logical CPUs |
| Docker memory | 8,216,862,720 bytes (7.65 GiB) |
| Backend | Java 21, Spring Boot 3.5.7, production profile |
| Runtime image | `eclipse-temurin:21-jdk` |
| Database and cache | `postgres:15-alpine`, `redis:7-alpine` |
| Load generator | k6 v2.0.0 (commit/devel, go1.26.3, darwin/arm64) |
| Build and load generation | Local Java/Maven and k6, backend/database/cache in Docker |
| Backend source revision | `3a198eaf51cbf6743a3ad481f47334423879d4b3` |

Docker resources are shared across services. Image IDs, source hashes and execution conditions are recorded in the manifest.

</details>
