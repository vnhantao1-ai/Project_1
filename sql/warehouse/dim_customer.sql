
CREATE OR REPLACE TABLE dim_customer (
    customer_id VARCHAR PRIMARY KEY,
    name VARCHAR,
    gender VARCHAR,
    city VARCHAR
);

INSERT INTO dim_customer
SELECT customer_id, name, gender, city
FROM staging_customers;

SELECT * FROM dim_customer;
