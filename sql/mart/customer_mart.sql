CREATE OR REPLACE TABLE customer_mart(
    name VARCHAR,
    city VARCHAR,
    number_of_orders INT,
    total_spent DECIMAL
);

INSERT INTO customer_mart (name, city, number_of_orders, total_spent)
SELECT dc.name, dc.city, SUM(fo.quantity) AS number_of_orders, SUM(fo.total_amount) AS total_spent
FROM dim_customer AS dc
JOIN fact_order AS fo
ON dc.customer_id = fo.customer_id
GROUP BY dc.name, dc.city, dc.customer_id;

SELECT *
FROM customer_mart;