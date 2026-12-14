-- Write your code here
SELECT
    e.employee_id,
    e.name,
    AVG(p.score) AS avg_score,
    NTILE(4) OVER (ORDER BY AVG(p.score) DESC) AS performance_quartile
FROM employees e
JOIN performance p ON p.employee_id = e.employee_id
GROUP BY e.employee_id, e.name;