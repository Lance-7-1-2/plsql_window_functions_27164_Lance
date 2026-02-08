-- AVG() with ROWS frame: Moving average of specific rows
-- Business Use: Smooth transaction volatility for trend analysis
SELECT 
    transaction_id,
    transaction_date,
    amount,
    -- 3-transaction moving average
    ROUND(AVG(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) as avg_3rows,
    -- 5-transaction moving average
    ROUND(AVG(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
    ), 2) as avg_5rows,
    -- Min/Max in 5-row window
    MIN(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
    ) as min_5rows,
    MAX(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
    ) as max_5rows
FROM TRANSACTIONS
ORDER BY transaction_date;