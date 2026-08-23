# Basic E-commerce Data Pipeline
## 1. Introduction

This project is a basic ETL data pipeline built with Python and DuckDB.

The purpose of this project is to practice the fundamental concepts of Data Engineering, including:

- Data extraction from CSV files
- Data cleaning and transformation
- Data loading into a Data Warehouse
- Data Warehouse modeling using Fact and Dimension tables
- Creating Data Marts for different departments
- Building an end-to-end ETL pipeline

The project uses a simple e-commerce dataset containing customers, products, and orders.
## 2. Technologies
- Python: Build and run the ETL pipeline
- Pandas: Data extraction and transformation
- DuckDB: Data Warehouse
- SQL: Data modeling and Data Mart creation
- VS Code: Development environment
- Git: Version control
## 3. Data Sources

The project uses three CSV files as raw data sources.

Customers

Contains customer information such as:

- Customer ID
- Customer name
- Gender
- City

Contains product information such as:

- Product ID
- Product name
- Category
- Price

Contains transaction information such as:

- Order ID
- Customer ID
- Product ID
- Quantity
- Order date
## 4. ETL Process
### Extract

The pipeline extracts raw data from CSV files using Pandas.

### Transform

The extracted data is cleaned and transformed before being loaded into the Data Warehouse.

Main transformation steps include:

- Removing duplicate records
- Handling missing values
- Standardizing text data
- Converting data types
- Validating data
- Calculating total transaction value

### Load

The transformed data is loaded into a DuckDB database.

The database acts as the project's Data Warehouse.
# 5. Data Warehouse Design

The Data Warehouse follows a basic Star Schema.

Main columns:

- order_id
- customer_id
- product_id
- quantity
- order_date
- total_amount
# 9. Running the Project
### 1. Clone the repository
git clone https://github.com/vnhantao1-ai/Project_1
cd data_pipeline_project
### 2. Install dependencies
pip install -r requirements.txt
### 3. Run the pipeline
python src/pipeline.py