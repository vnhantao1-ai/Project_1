CREATE OR REPLACE TABLE product_mart(
    product_name VARCHAR,
    category VARCHAR,
    quantity_sold INT,
    revenue DECIMAL
);

INSERT INTO product_mart (product_name, category, quantity_sold, revenue)
SELECT dp.product_name, dp.category, SUM(fo.quantity) AS quantity_sold, SUM(fo.total_amount) AS revenue
FROM dim_product AS dp
JOIN fact_order AS fo
ON dp.product_id = fo.product_id
GROUP BY dp.product_name, dp.category;

SELECT *
FROM product_mart;