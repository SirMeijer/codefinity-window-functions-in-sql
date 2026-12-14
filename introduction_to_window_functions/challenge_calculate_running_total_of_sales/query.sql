-- Write your code here
-- Write a query to calculate the running total of sales amount for each employee, ordered by sale_date.

-- For each row in the sales table, calculate a running total of the amount for the same employee_id.
-- The running total should be ordered by sale_date. If two sales have the same date for the same employee, use sale_id to break ties.
-- The output should include columns: sale_id, sale_date, employee_id, amount, and the calculated running total as running_total.
-- The results should be ordered by employee_id, then by sale_date, then by sale_id.

SELECT
    sale_id,
    sale_date,
    employee_id,
    amount,
    SUM(amount) OVER (PARTITION BY employee_id ORDER BY sale_date, sale_id) AS running_total
FROM sales
ORDER BY employee_id, sale_date, sale_id;