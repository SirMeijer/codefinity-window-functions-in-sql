-- Write your query here
SELECT employee_id, review_date, score, 
    AVG(score) OVER (
        PARTITION BY employee_id
        ORDER BY review_date
        RANGE BETWEEN INTERVAL '3 months' PRECEDING AND CURRENT ROW
    ) AS rolling_3_month_avg_score
FROM performance
ORDER BY employee_id, review_date;