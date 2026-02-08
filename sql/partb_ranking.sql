-- RANKING FUNCTIONS: Compare ROW_NUMBER, RANK, DENSE_RANK, PERCENT_RANK
-- Business Goal: Rank products by total sales within each region
WITH regional_sales AS (
    SELECT 
        c.region,
        p.product_name,
        p.category,
        SUM(t.amount) as total_sales,
        COUNT(t.transaction_id) as transaction_count
    FROM TRANSACTIONS t
    INNER JOIN CUSTOMERS c ON t.customer_id = c.customer_id
    INNER JOIN PRODUCTS p ON t.product_id = p.product_id
    GROUP BY c.region, p.product_name, p.category
)
SELECT 
    region,
    product_name,
    category,
    total_sales,
    transaction_count,
    -- Different ranking methods comparison
    ROW_NUMBER() OVER (PARTITION BY region ORDER BY total_sales DESC) as row_num,
    RANK() OVER (PARTITION BY region ORDER BY total_sales DESC) as rank,
    DENSE_RANK() OVER (PARTITION BY region ORDER BY total_sales DESC) as dense_rank,
    ROUND(PERCENT_RANK() OVER (PARTITION BY region ORDER BY total_sales DESC), 3) as percent_rank
FROM regional_sales
ORDER BY region, total_sales DESC;