-- File: sql/window_ntile.sql
-- NTILE(4): Divide customers into 4 equal-sized groups
-- Business Use: Customer segmentation for targeted marketing
WITH customer_stats AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        c.region,
        COUNT(t.transaction_id) as purchase_count,
        SUM(t.amount) as total_spent,
        MAX(t.transaction_date) as last_purchase
    FROM CUSTOMERS c
    LEFT JOIN TRANSACTIONS t ON c.customer_id = t.customer_id
    GROUP BY c.customer_id, c.customer_name, c.region
)
SELECT 
    customer_id,
    customer_name,
    region,
    purchase_count,
    total_spent,
    last_purchase,
    -- Divide into 4 quartiles by spending
    NTILE(4) OVER (ORDER BY total_spent DESC NULLS LAST) as spending_quartile,
    -- Marketing actions based on quartile
    CASE NTILE(4) OVER (ORDER BY total_spent DESC NULLS LAST)
        WHEN 1 THEN 'Platinum: Exclusive offers, priority service'
        WHEN 2 THEN 'Gold: Premium promotions, loyalty rewards'
        WHEN 3 THEN 'Silver: Standard marketing, cross-sell offers'
        WHEN 4 THEN 'Bronze: Re-engagement campaigns, win-back offers'
        ELSE 'No purchases: Welcome offers, first-time discounts'
    END as marketing_strategy
FROM customer_stats
ORDER BY spending_quartile, total_spent DESC;

-- BUSINESS INTERPRETATION:
-- NTILE(4) creates equal-sized customer segments. Platinum (top 25%) 
-- receives VIP treatment, Bronze gets reactivation campaigns. This 
-- enables efficient marketing budget allocation based on customer value.