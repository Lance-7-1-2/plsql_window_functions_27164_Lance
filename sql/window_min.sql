-- MIN() with ROWS and RANGE frames: Find minimum values in windows
-- Business Use: Identify low sales periods and price floors
SELECT 
    transaction_id,
    transaction_date,
    amount,
    -- Minimum in last 3 transactions (ROWS)
    MIN(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) as min_last_3rows,
    
    -- Minimum in last 5 transactions (ROWS)  
    MIN(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
    ) as min_last_5rows,
    
    -- Minimum in last 7 days (RANGE - date-based)
    MIN(amount) OVER (
        ORDER BY transaction_date 
        RANGE BETWEEN INTERVAL '7' DAY PRECEDING AND CURRENT ROW
    ) as min_last_7days,
    
    -- Overall minimum up to current point
    MIN(amount) OVER (
        ORDER BY transaction_date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) as running_min_all
FROM TRANSACTIONS
ORDER BY transaction_date;