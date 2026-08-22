CREATE OR REPLACE TABLE dim_product(
    product_id VARCHAR PRIMARY KEY,
    product_name VARCHAR,
    category VARCHAR,
    price VARCHAR
);

INSERT INTO dim_product
SELECT product_id,product_name,category,price
FROM staging_products;

SELECT *
FROM dim_product;