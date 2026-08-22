CREATE OR REPLACE TABLE dim_order(
    order_id VARCHAR(100) PRIMARY KEY,
    customer_id VARCHAR(100),
    product_id VARCHAR(100),
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

INSERT INTO dim_order (order_id, customer_id, product_id, quantity, order_date)
SELECT order_id,customer_id,product_id,quantity,order_date
FROM staging_orders;

CREATE OR REPLACE TABLE fact_order(
    order_id VARCHAR(100) PRIMARY KEY,
    customer_id VARCHAR(100),
    product_id VARCHAR(100),
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    total_amount DECIMAL(10, 2)
);

INSERT INTO fact_order (order_id, customer_id, product_id, quantity, order_date, total_amount)
SELECT o.order_id ,o.customer_id ,o.product_id ,o.quantity ,o.order_date,
        o.quantity::DECIMAL * dp.price::DECIMAL AS total_amount
FROM dim_order AS o
JOIN dim_product AS dp
ON o.product_id = dp.product_id;

SELECT *
FROM fact_order;