BEGIN;
INSERT INTO users (username, email, password_hash, display_name)
VALUES ('e2e_bench', 'submitter@benchmark.invalid', crypt(:'password', gen_salt('bf', 10)), 'E2E Submitter')
RETURNING id AS user_id \gset
INSERT INTO users (username, email, password_hash, display_name)
VALUES ('e2e_viewer', 'viewer@benchmark.invalid', crypt(:'password', gen_salt('bf', 10)), 'E2E Viewer');

INSERT INTO permissions (name) VALUES ('OJ_PROBLEM_SUBMIT') RETURNING id AS permission_id \gset
INSERT INTO roles (name) VALUES ('BENCH_SUBMITTER') RETURNING id AS role_id \gset
INSERT INTO user_roles (user_id, role_id) VALUES (:user_id, :role_id);
INSERT INTO role_permissions (role_id, permission_id) VALUES (:role_id, :permission_id);
INSERT INTO teachers (user_id, full_name) VALUES (:user_id, 'E2E Benchmark') RETURNING id AS teacher_id \gset
INSERT INTO online_judge_problems
    (title, problem_scope, difficulty, created_by_teacher_id, total_testcase, is_public, is_active)
VALUES ('E2E: sum of two integers', 'PRACTICE', 'EASY', :teacher_id, :testcases, true, true)
RETURNING id AS problem_id \gset
INSERT INTO problem_testcases (problem_id, order_index, input_data, expected_output)
SELECT :problem_id, position, format(E'%s %s\n', position * 13 - 100, position * 7 + 3),
       format(E'%s\n', position * 20 - 97)
FROM generate_series(1, :testcases) AS position;
COMMIT;
SELECT json_build_object('userId', :user_id, 'problemId', :problem_id);
