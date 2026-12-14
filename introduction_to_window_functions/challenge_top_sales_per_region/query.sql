-- Write your code here
WITH ranked AS (
    SELECT 
        region,
        employee_id,
        amount,
        ROW_NUMBER() OVER (PARTITION BY region ORDER BY amount DESC) AS rank
    FROM sales
)
SELECT region, employee_id, amount
FROM ranked
WHERE rank = 1;