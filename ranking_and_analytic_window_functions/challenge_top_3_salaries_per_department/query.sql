-- Write your code here
WITH ranking AS (
    SELECT
        employee_id, name, department, salary,
        RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rank
    FROM employees
)
SELECT employee_id, name, department, salary
FROM ranking
WHERE rank <= 3
ORDER BY department, salary DESC, name;