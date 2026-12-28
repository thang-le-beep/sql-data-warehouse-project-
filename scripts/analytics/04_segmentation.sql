WITH c AS (
    SELECT customer_key, SUM(sales_amount) AS spending,
           DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan
    FROM gold.fact_sales
    GROUP BY customer_key
), s AS (
    SELECT CASE WHEN lifespan >= 12 AND spending > 5000 THEN 'VIP'
                WHEN lifespan >= 12 THEN 'Regular'
                ELSE 'New' END AS segment
    FROM c
)
SELECT segment, COUNT(*) AS customers
FROM s
GROUP BY segment
ORDER BY customers DESC;
