# End-to-end OLD / NEW benchmark

Order: OLD → NEW. Each variant: 50 measured submissions, 3 separate warm-ups, 20 testcases per submission, 20 Judge0 workers, language cpp.

| Metric | OLD | NEW |
|---|---:|---:|
| p95 time to final verdict | 3732.80 ms | 3387.90 ms |
| p95 submit response | 657.30 ms | 624.40 ms |
| Completed submissions | 50/50 | 50/50 |
| Failed submissions / timeouts | 0 / 0 | 0 / 0 |

Observed p95 reduction: 9.24%. Negative values mean NEW was slower in this pair.

One sample is the time from starting POST /online-judge/submissions to receiving the matching final verdict over SockJS/STOMP. Authentication, subscription readiness, warm-up and pacing are outside this metric. All submission verdicts, testcase outputs and problem counters were checked in PostgreSQL.

This is one local pair. Repeat pairs with reversed order and report the conditions and variability before using a representative result on a CV.
