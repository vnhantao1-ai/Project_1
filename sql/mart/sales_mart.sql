CREATE OR REPLACE TABLE sales_mart(
    order_date DATE,
    product_name VARCHAR,
    category VARCHAR,
    quantity VARCHAR,
    revenue DECIMAL
);

INSERT INTO sales_mart (order_date, product_name, category, quantity, revenue)
SELECT fo.order_date, dp.product_name, dp.category, fo.quantity, SUM(fo.total_amount::DECIMAL) AS revenue
FROM dim_product AS dp
JOIN fact_order AS fo
ON dp.product_id = fo.product_id
GROUP BY fo.order_date, dp.product_name, dp.category, fo.quantity;

SELECT *
FROM sales_mart;