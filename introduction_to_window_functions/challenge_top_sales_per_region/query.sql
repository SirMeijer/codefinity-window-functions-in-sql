-- Write your code here
SELECT region, employee_id, amount
FROM (
    SELECT 
        region,
        employee_id,
        amount,
        ROW_NUMBER() OVER (PARTITION BY region ORDER BY amount DESC) AS rank
    FROM sales
) AS ranked
WHERE rank = 1;