-- Write your code here
SELECT
    e.employee_id,
    e.name,
    p.review_date,
    p.score,
    p.score - LAG(score) OVER (
        PARTITION BY e.employee_id
        ORDER BY review_date
    ) AS score_difference
FROM performance p
JOIN employees e ON e.employee_id = p.employee_id
ORDER BY p.employee_id, p.review_date;