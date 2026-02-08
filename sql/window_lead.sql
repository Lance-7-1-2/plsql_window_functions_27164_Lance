-- LEAD(): Access data from following rows
-- Business Use: Forecasting and next-period planning
WITH customer_sequence AS (
    SELECT 
        customer_id,
        transaction_date,
        amount,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY transaction_date) as purchase_number
    FROM TRANSACTIONS
)
SELECT 
    customer_id,
    purchase_number,
    transaction_date as current_purchase_date,
    amount as current_amount,
    -- Next purchase date for this customer
    LEAD(transaction_date, 1) OVER (
        PARTITION BY customer_id 
        ORDER BY transaction_date
    ) as next_purchase_date,
    -- Days between purchases
    LEAD(transaction_date, 1) OVER (
        PARTITION BY customer_id 
        ORDER BY transaction_date
    ) - transaction_date as days_to_next_purchase,
    -- Next purchase amount
    LEAD(amount, 1) OVER (
        PARTITION BY customer_id 
        ORDER BY transaction_date
    ) as next_purchase_amount
FROM customer_sequence
ORDER BY customer_id, purchase_number;
