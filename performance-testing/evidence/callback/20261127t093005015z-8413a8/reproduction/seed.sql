\if :{?measured_submissions}
\else
\set measured_submissions 500
\endif

BEGIN;
INSERT INTO users (username, email, password_hash)
VALUES ('callback_bench', 'callback@example.invalid', 'unused') RETURNING id AS user_id \gset
INSERT INTO teachers (user_id, full_name)
VALUES (:user_id, 'Callback Benchmark') RETURNING id AS teacher_id \gset
INSERT INTO online_judge_problems (title, problem_scope, difficulty, created_by_teacher_id, total_testcase, total_submissions)
VALUES ('Callback benchmark', 'PRACTICE', 'EASY', :teacher_id, 20, :measured_submissions + 1) RETURNING id AS problem_id \gset
INSERT INTO problem_testcases (problem_id, order_index, input_data, expected_output)
SELECT :problem_id, n, '42', '42' FROM generate_series(1, 20) AS n;

-- Group 0 warms up the JVM. Each measured group has 20 testcase callbacks.
WITH submissions AS (
    INSERT INTO online_judge_submissions (problem_id, user_id, language_id, source_code)
    SELECT :problem_id, :user_id, 71, 'callback-' || n FROM generate_series(0, :measured_submissions) AS n
    RETURNING id, source_code
)
INSERT INTO online_judge_submission_details (submission_id, testcase_id, token)
SELECT s.id, t.id, s.source_code || '-' || t.order_index
FROM submissions s CROSS JOIN problem_testcases t
WHERE t.problem_id = :problem_id;
COMMIT;
