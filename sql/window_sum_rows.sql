-- SUM() with ROWS frame: Row-by-row cumulative sum
-- Business Use: Daily revenue tracking and cash flow analysis
SELECT 
    transaction_date,
    amount,
    -- Running total counting specific rows
    SUM(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) as running_total_rows,
    -- Last 3 transactions sum
    SUM(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) as sum_last_3_rows
FROM TRANSACTIONS
ORDER BY transaction_date;