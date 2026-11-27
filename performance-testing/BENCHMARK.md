# CodeLearning Callback Benchmarks

**Redis atomic counters cut judge-callback p95 latency from ~151 ms to ~87 ms (median of 10 runs), a 41.69% median per-pair reduction vs PostgreSQL row locks.**

![Callback p95 latency for all ten PostgreSQL and Redis comparison pairs, with dashed implementation median lines](evidence/chart-callback-p95.svg)

PostgreSQL callbacks for one submission queue on a single parent-row lock and re-run COUNT/SUM queries. Redis performs INCR per callback and aggregates the verdict once the counter completes.

| Key numbers | Result |
|---|---|
| **Callback p95 (median of 10 pairs)** | **PostgreSQL ~151 ms → Redis ~87 ms (−41.69% median per-pair reduction)** |
| Consistency | Redis lower in 10/10 pairs |
| Correctness | 20,000/20,000 checks passed, 0 HTTP failures |

Each k6 check validates the HTTP status and application success fields of one callback response, and PostgreSQL verification after each run confirms testcase outputs, final Accepted verdicts and the problem's Accepted counter.

Local Docker, 10 paired runs × 1,000 callbacks per implementation. Method, raw data and screenshots below.

<details>
<summary>Per-pair results</summary>

All latencies below are per-run p95 values in milliseconds. p95 describes the response time at or below which approximately 95% of samples completed.

| Pair | Execution order | PostgreSQL p95 (ms) | Redis p95 (ms) | Reduction |
|---|---|---:|---:|---:|
| 1 | Redis → PostgreSQL | 163.45 | 83.28 | 49.05% |
| 2 | PostgreSQL → Redis | 152.52 | 82.64 | 45.81% |
| 3 | PostgreSQL → Redis | 147.39 | 86.12 | 41.57% |
| 4 | Redis → PostgreSQL | 149.43 | 84.23 | 43.63% |
| 5 | Redis → PostgreSQL | 154.46 | 89.89 | 41.80% |
| 6 | PostgreSQL → Redis | 142.07 | 104.03 | 26.77% |
| 7 | PostgreSQL → Redis | 141.57 | 88.70 | 37.34% |
| 8 | Redis → PostgreSQL | 150.85 | 90.05 | 40.30% |
| 9 | PostgreSQL → Redis | 151.83 | 90.94 | 40.11% |
| 10 | Redis → PostgreSQL | 190.24 | 83.82 | 55.94% |

Each implementation processed **50 submissions × 20 callbacks per run** after one separate warm-up submission. The 20 runs therefore covered **1,000 measured submissions** and **20,000 measured callback requests**. [Run conditions and evidence inventory](evidence/callback-campaigns/20261127t044255158z-195690/manifest.json)

The headline latencies are rounded medians of the ten run-level p95 values. The headline percentage is the median of the ten per-pair percentage reductions. [Callback statistics](evidence/callback-campaigns/20261127t044255158z-195690/summary.json)

</details>

<details>
<summary>Engineering change</summary>

When multiple testcase callbacks arrive for the same submission, the PostgreSQL implementation acquires a pessimistic write lock on the parent submission within a transaction. It saves the testcase result and queries the detail rows with COUNT/SUM to determine whether judging has finished. Callbacks for that submission compete for the same parent-row lock.

The Redis implementation saves testcase results in PostgreSQL and increments a per-submission counter with Redis INCR. The counter determines when to aggregate the final verdict. Completed counters are deleted, and in-progress counters have a one-hour TTL. The application sends progress and final results through WebSockets. [Redis callback implementation](../backend/src/main/java/com/thanhmila/codelearning/service/oj/OjSubmissionService.java) · [PostgreSQL baseline patch](callback/old.patch)

</details>

<details>
<summary>Measurement methodology and calculation formulas</summary>

| Condition | Callback campaign |
| --- | --- |
| Sample unit | One callback HTTP request |
| Measured metric | k6 `http_req_duration` |
| Number of comparisons | 10 paired runs |
| Samples per implementation per comparison | 1,000 callbacks across 50 submissions |
| Testcases per submission | 20 |
| Load generation | One k6 VU sends 20 callbacks in parallel, then starts the next batch |
| Warm-up per implementation per run | One submission, 20 callbacks |
| Execution order | PostgreSQL first in 5 pairs, Redis first in 5 pairs |
| IP quota during measurement | 1,000,000 requests/minute in benchmark images |
| Execution engine | k6 sends predefined Accepted callback payloads |

### Callback timing and calculation

k6 measures the HTTP request from sending the callback through receiving the backend response. Each run uses fresh backend, PostgreSQL and Redis containers with the same fixtures and backend source snapshot. The request path retains the rate-limit check, and the benchmark build raises the IP quota for continuous callback batches. Archived quota tests exercise both the application quota and the benchmark quota.

~~~text
paired reduction (%) = (PostgreSQL p95 − Redis p95) / PostgreSQL p95 × 100

headline reduction = median of the 10 paired reductions
interquartile range = 25th to 75th percentiles of the 10 paired reductions
~~~

Each p95 is calculated within its run. The headline summarizes the ten paired reductions using the report's linear-interpolation quantile calculation. [Callback script](callback/callback.ts) · [Statistical calculation](callback/report.mjs) · [Quota test reports](evidence/callback-campaigns/20261127t044255158z-195690/quota-tests)

</details>

<details>
<summary>Recorded environment</summary>

| Component | Recorded configuration |
|---|---|
| Measurement dates | November 26–27, 2026 (UTC) |
| Docker server | Linux, x86_64, Docker 25.0.3 |
| CPU resources reported by Docker | 12 logical CPUs |
| Memory reported by Docker | 12,391,276,544 bytes, approximately 11.54 GiB |
| Backend | Java 21, Spring Boot 3.5.7, production Spring profile |
| Application database and cache | PostgreSQL 15 Alpine, Redis 7 Alpine |
| Load generator | Grafana k6 2.0.0 |
| Backend source revision recorded in the callback manifest | `d8c52c70f8dbd207ab4fd3dc4edb0ab6f1c5d0a9` |

The callback manifest retains the backend source hash, fixture and script hashes, execution order, Docker resource information and image IDs used during measurement. Archived source hashes identify the snapshot used for those runs, including files whose paths subsequently moved. [Callback manifest](evidence/callback-campaigns/20261127t044255158z-195690/manifest.json)

</details>

<details>
<summary>Reproduce and verify</summary>

Run the following commands from the repository root. The benchmark runners require Docker with Compose, Git and Node.js 22.18 or newer.

Verify the archived measurements and SHA-256 checksums.

~~~sh
node performance-testing/tools/evidence.mjs
~~~

Run the ten-pair continuous callback campaign.

~~~sh
node performance-testing/callback/run.mjs --pairs 10 --unthrottled
~~~

On Windows, add `--screenshots` to capture each measured k6 console window. New callback campaigns archive their generated report and measurements under `evidence/callback-campaigns/<run-id>/`.

Check the scripts and reporting logic.

~~~sh
npm ci --prefix performance-testing
npm test --prefix performance-testing
npm run typecheck --prefix performance-testing
~~~

Regenerate the chart from the archived callback summary.

~~~sh
npm run chart --prefix performance-testing
~~~

</details>

<details>
<summary>Evidence inventory and k6 console screenshots</summary>

| Artifact | Contents |
|---|---|
| [Callback campaign summary](evidence/callback-campaigns/20261127t044255158z-195690/summary.json) | All ten paired p95 values, reductions, median and quartiles |
| [Callback campaign manifest](evidence/callback-campaigns/20261127t044255158z-195690/manifest.json) | Conditions, source hashes, image IDs and per-file SHA-256 checksums |
| [Evidence manifest](evidence/manifest.json) | Archive file inventory and SHA-256 checksums |

### Original k6 console screenshots

The callback campaign includes 20 original console-window captures taken after the measured commands completed. Open an image to inspect the corresponding k6 output.

| Pair | PostgreSQL | Redis |
|---|---|---|
| 1 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-01/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-01/redis/measure/console.png) |
| 2 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-02/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-02/redis/measure/console.png) |
| 3 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-03/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-03/redis/measure/console.png) |
| 4 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-04/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-04/redis/measure/console.png) |
| 5 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-05/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-05/redis/measure/console.png) |
| 6 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-06/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-06/redis/measure/console.png) |
| 7 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-07/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-07/redis/measure/console.png) |
| 8 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-08/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-08/redis/measure/console.png) |
| 9 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-09/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-09/redis/measure/console.png) |
| 10 | [PostgreSQL console](evidence/callback-campaigns/20261127t044255158z-195690/pair-10/postgres/measure/console.png) | [Redis console](evidence/callback-campaigns/20261127t044255158z-195690/pair-10/redis/measure/console.png) |

</details>
