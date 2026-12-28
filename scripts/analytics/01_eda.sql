SELECT MIN(order_date) AS first_order, MAX(order_date) AS last_order,
       SUM(sales_amount) AS total_sales, SUM(quantity) AS total_quantity,
       COUNT(DISTINCT order_number) AS total_orders
FROM gold.fact_sales;
