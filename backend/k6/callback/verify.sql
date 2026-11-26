-- The fixture is the only problem in this disposable database.
WITH per_submission AS (
    SELECT s.source_code, s.verdict, COUNT(d.id) AS details,
           COUNT(*) FILTER (WHERE d.verdict = 'ACCEPTED' AND d.stdout = '42') AS accepted_details
    FROM online_judge_submissions s
    LEFT JOIN online_judge_submission_details d ON d.submission_id = s.id
    GROUP BY s.id
)
SELECT COUNT(*) FILTER (WHERE source_code <> 'callback-0' AND verdict = 'ACCEPTED'
                        AND details = 20 AND accepted_details = 20) AS measured_complete,
       COUNT(*) FILTER (WHERE source_code = 'callback-0' AND verdict = 'ACCEPTED'
                        AND details = 20 AND accepted_details = 20) AS warmup_complete,
       (SELECT total_accepted FROM online_judge_problems WHERE title = 'Callback benchmark') AS problem_accepted
FROM per_submission;
