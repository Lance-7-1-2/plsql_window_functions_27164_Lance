-- MAX() with ROWS and RANGE frames: Find maximum values in windows
-- Business Use: Identify peak sales and price ceilings
SELECT 
    transaction_id,
    transaction_date,
    amount,
    -- Maximum in last 3 transactions (ROWS)
    MAX(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) as max_last_3rows,
    
    -- Maximum in last 5 transactions (ROWS)
    MAX(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
    ) as max_last_5rows,
    
    -- Maximum in last 7 days (RANGE - date-based)
    MAX(amount) OVER (
        ORDER BY transaction_date 
        RANGE BETWEEN INTERVAL '7' DAY PRECEDING AND CURRENT ROW
    ) as max_last_7days,
    
    -- Overall maximum up to current point
    MAX(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) as running_max_all
FROM TRANSACTIONS
ORDER BY transaction_date;