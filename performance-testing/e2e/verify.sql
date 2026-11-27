WITH requested AS (
    SELECT value::bigint AS id FROM jsonb_array_elements_text(:'submission_ids'::jsonb)
), per_submission AS (
    SELECT s.id, s.verdict,
           COUNT(d.id) AS detail_count,
           COUNT(d.id) FILTER (
               WHERE d.verdict = 'ACCEPTED'
                 AND rtrim(d.stdout, E'\r\n') = rtrim(t.expected_output, E'\r\n')
           ) AS correct_details
    FROM requested r
    JOIN online_judge_submissions s ON s.id = r.id
    LEFT JOIN online_judge_submission_details d ON d.submission_id = s.id
    LEFT JOIN problem_testcases t ON t.id = d.testcase_id
    WHERE s.problem_id = :problem_id
      AND s.user_id = :user_id
    GROUP BY s.id
)
SELECT json_build_object(
    'requested', (SELECT COUNT(*) FROM requested),
    'found', COUNT(*),
    'complete', COUNT(*) FILTER (
        WHERE verdict = 'ACCEPTED' AND detail_count = :testcases AND correct_details = :testcases
    ),
    'totalSubmissions', (SELECT COUNT(*) FROM online_judge_submissions),
    'problemSubmissions', (SELECT total_submissions FROM online_judge_problems WHERE id = :problem_id),
    'problemAccepted', (SELECT total_accepted FROM online_judge_problems WHERE id = :problem_id)
)
FROM per_submission;
