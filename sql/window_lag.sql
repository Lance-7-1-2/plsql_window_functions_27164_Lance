-- LAG(): Access data from previous rows
-- Business Use: Month-over-month and day-over-day comparisons
WITH daily_sales AS (
    SELECT 
        transaction_date,
        SUM(amount) as daily_revenue,
        COUNT(transaction_id) as transaction_count
    FROM TRANSACTIONS
    GROUP BY transaction_date
)
SELECT 
    transaction_date,
    daily_revenue,
    transaction_count,
    -- Previous day's revenue
    LAG(daily_revenue, 1) OVER (ORDER BY transaction_date) as prev_day_revenue,
    -- Day-over-day change
    daily_revenue - LAG(daily_revenue, 1) OVER (ORDER BY transaction_date) as daily_change,
    -- Percentage change
    ROUND(
        (daily_revenue - LAG(daily_revenue, 1) OVER (ORDER BY transaction_date)) / 
        LAG(daily_revenue, 1) OVER (ORDER BY transaction_date) * 100, 
        2
    ) as percent_change
FROM daily_sales
ORDER BY transaction_date;