# Judge0 Callback Performance

Replaced per-callback PostgreSQL row locks and COUNT/SUM progress checks with **Redis atomic counters**.

| Median paired p95 reduction | Pairs favoring Redis | Measured callback checks passed |
|:---:|:---:|:---:|
| **41.69%** | **10 / 10** | **20,000 / 20,000** |

Median of the **10 per-pair percentage reductions**; interquartile range **40.16–45.27%**.

**Workload:** 1,000 measured callbacks per implementation per pair, **20 concurrent callbacks**. Local continuous-batch workload; IP quota increased only in the test containers.

**Validation:** zero HTTP failures; Accepted verdicts, testcase outputs and finalization counters verified in PostgreSQL.

[Raw evidence and checksums](evidence/callback-campaigns/20261127t044255158z-195690/manifest.json) · [Statistics](evidence/callback-campaigns/20261127t044255158z-195690/summary.json)

<details>
<summary><strong>Full results</strong> — all 10 comparison pairs</summary>

| Pair | PostgreSQL p95 (ms) | Redis p95 (ms) | Reduction |
|---|---:|---:|---:|
| 1 | 163.45 | 83.28 | 49.05% |
| 2 | 152.52 | 82.64 | 45.81% |
| 3 | 147.39 | 86.12 | 41.57% |
| 4 | 149.43 | 84.23 | 43.63% |
| 5 | 154.46 | 89.89 | 41.80% |
| 6 | 142.07 | 104.03 | 26.77% |
| 7 | 141.57 | 88.70 | 37.34% |
| 8 | 150.85 | 90.05 | 40.30% |
| 9 | 151.83 | 90.94 | 40.11% |
| 10 | 190.24 | 83.82 | 55.94% |

</details>

<details>
<summary><strong>Console evidence</strong> — 20 original screenshots</summary>

Actual console-window screenshots captured immediately after each measured k6 command completed. Open a pair to view both implementations.

<details>
<summary>Pair 1 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 1](evidence/callback-campaigns/20261127t044255158z-195690/pair-01/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 1](evidence/callback-campaigns/20261127t044255158z-195690/pair-01/redis/measure/console.png)

</details>

<details>
<summary>Pair 2 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 2](evidence/callback-campaigns/20261127t044255158z-195690/pair-02/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 2](evidence/callback-campaigns/20261127t044255158z-195690/pair-02/redis/measure/console.png)

</details>

<details>
<summary>Pair 3 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 3](evidence/callback-campaigns/20261127t044255158z-195690/pair-03/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 3](evidence/callback-campaigns/20261127t044255158z-195690/pair-03/redis/measure/console.png)

</details>

<details>
<summary>Pair 4 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 4](evidence/callback-campaigns/20261127t044255158z-195690/pair-04/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 4](evidence/callback-campaigns/20261127t044255158z-195690/pair-04/redis/measure/console.png)

</details>

<details>
<summary>Pair 5 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 5](evidence/callback-campaigns/20261127t044255158z-195690/pair-05/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 5](evidence/callback-campaigns/20261127t044255158z-195690/pair-05/redis/measure/console.png)

</details>

<details>
<summary>Pair 6 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 6](evidence/callback-campaigns/20261127t044255158z-195690/pair-06/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 6](evidence/callback-campaigns/20261127t044255158z-195690/pair-06/redis/measure/console.png)

</details>

<details>
<summary>Pair 7 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 7](evidence/callback-campaigns/20261127t044255158z-195690/pair-07/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 7](evidence/callback-campaigns/20261127t044255158z-195690/pair-07/redis/measure/console.png)

</details>

<details>
<summary>Pair 8 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 8](evidence/callback-campaigns/20261127t044255158z-195690/pair-08/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 8](evidence/callback-campaigns/20261127t044255158z-195690/pair-08/redis/measure/console.png)

</details>

<details>
<summary>Pair 9 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 9](evidence/callback-campaigns/20261127t044255158z-195690/pair-09/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 9](evidence/callback-campaigns/20261127t044255158z-195690/pair-09/redis/measure/console.png)

</details>

<details>
<summary>Pair 10 — k6 console screenshots</summary>

**PostgreSQL progress tracking**

![PostgreSQL callback benchmark pair 10](evidence/callback-campaigns/20261127t044255158z-195690/pair-10/postgres/measure/console.png)

**Redis atomic counters**

![Redis callback benchmark pair 10](evidence/callback-campaigns/20261127t044255158z-195690/pair-10/redis/measure/console.png)

</details>

</details>

<details>
<summary><strong>Method</strong> — workload, controls and calculation</summary>

- Each run measures **50 submissions × 20 callbacks**, with 1 separate warm-up submission. k6 sends Accepted testcase payloads directly to the backend.
- Fresh PostgreSQL, Redis and backend per run; the same source snapshot and fixtures for both implementations.
- Order is balanced: **5 pairs start with PostgreSQL**, **5 with Redis**.
- Continuous batches without artificial pauses. IP quota is 1,000,000/minute only in the test images; the rate-limit check stays in the request path. Production configuration is unchanged.
- Metric: k6 `http_req_duration`. Calculate `(PostgreSQL p95 − Redis p95) / PostgreSQL p95 × 100` for each pair, then take the median of those percentages.
- Percentiles are calculated per run; no pooled percentile is claimed. Results describe this local callback workload.

</details>

## Reproduce

Docker/Compose, Git and Node.js 22.18+. Windows is required for console screenshots. From the repository root:

```powershell
node performance-testing/callback/run.mjs --pairs 10 --screenshots --unthrottled
```

Verify the archived results: `node performance-testing/tools/evidence.mjs`.
