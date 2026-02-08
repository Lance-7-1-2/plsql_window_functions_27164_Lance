-- AVG() with RANGE frame: Date-based moving average
-- Business Use: Time-period based smoothing for reporting
SELECT 
    transaction_date,
    amount,
    -- 3-day moving average (calendar days)
    ROUND(AVG(amount) OVER (
        ORDER BY transaction_date 
        RANGE BETWEEN INTERVAL '2' DAY PRECEDING AND CURRENT ROW
    ), 2) as avg_3day_range,
    -- 7-day moving average
    ROUND(AVG(amount) OVER (
        ORDER BY transaction_date 
        RANGE BETWEEN INTERVAL '6' DAY PRECEDING AND CURRENT ROW
    ), 2) as avg_7day_range
FROM TRANSACTIONS
ORDER BY transaction_date;