-- Write your code here
SELECT 
    DATE_TRUNC('month', e.hire_date) AS signup_month,
    DATE_TRUNC('month', p.review_date) AS activity_month,
    ROUND(100 * (
        COUNT(DISTINCT CASE WHEN p.review_date IS NOT NULL THEN e.employee_id END) /
        COUNT(DISTINCT e.employee_id)
    ), 2) AS retention_rate
FROM employees e
JOIN performance p ON p.employee_id = e.employee_id
GROUP BY signup_month, activity_month, e.employee_id