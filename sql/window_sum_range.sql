-- SUM() with RANGE frame: Value-based cumulative sum
-- Business Use: Date-based aggregations ignoring multiple same-day transactions
SELECT 
    transaction_date,
    amount,
    -- Running total grouped by date (RANGE)
    SUM(amount) OVER (
        ORDER BY transaction_date 
        RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) as running_total_range,
    -- Last 7 days sum (date-based window)
    SUM(amount) OVER (
        ORDER BY transaction_date 
        RANGE BETWEEN INTERVAL '7' DAY PRECEDING AND CURRENT ROW
    ) as sum_last_7days
FROM TRANSACTIONS
ORDER BY transaction_date;