-- CUME_DIST(): Cumulative distribution (0 to 1)
-- Business Use: Understand value distribution across products/customers
SELECT 
    p.product_name,
    p.category,
    p.price,
    COUNT(t.transaction_id) as times_purchased,
    SUM(t.amount) as total_revenue,
    -- Cumulative distribution of revenue
    ROUND(CUME_DIST() OVER (ORDER BY SUM(t.amount) DESC), 3) as revenue_cume_dist,
    -- Cumulative distribution of purchase frequency  
    ROUND(CUME_DIST() OVER (ORDER BY COUNT(t.transaction_id) DESC), 3) as frequency_cume_dist,
    -- Business interpretation of position
    CASE 
        WHEN CUME_DIST() OVER (ORDER BY SUM(t.amount) DESC) <= 0.2 
            THEN 'Top 20% Revenue Generator'
        WHEN CUME_DIST() OVER (ORDER BY SUM(t.amount) DESC) <= 0.5 
            THEN 'Middle 30% Revenue'
        WHEN CUME_DIST() OVER (ORDER BY SUM(t.amount) DESC) <= 0.8 
            THEN 'Bottom 30% Revenue'
        ELSE 'Lowest 20% Revenue - Review'
    END as revenue_segment
FROM PRODUCTS p
LEFT JOIN TRANSACTIONS t ON p.product_id = t.product_id
GROUP BY p.product_name, p.category, p.price
ORDER BY total_revenue DESC;