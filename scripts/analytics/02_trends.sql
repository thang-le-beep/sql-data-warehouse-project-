WITH y AS (
    SELECT YEAR(order_date) AS order_year, SUM(sales_amount) AS sales
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY YEAR(order_date)
)
SELECT order_year, sales,
       SUM(sales) OVER (ORDER BY order_year) AS running_total,
       sales - LAG(sales) OVER (ORDER BY order_year) AS yoy_change
FROM y
ORDER BY order_year;
