import duckdb
import pandas as pd

def load(customer, order, product):
    con = duckdb.connect("sql/warehouse/ecommerce.duckdb")

    df_customers = pd.DataFrame(customer)
    con.register("temp_customers", df_customers)
    con.execute("CREATE OR REPLACE TABLE staging_customers AS SELECT * FROM temp_customers")

    df_orders = pd.DataFrame(order)
    con.register("temp_orders", df_orders)
    con.execute("CREATE OR REPLACE TABLE staging_orders AS SELECT * FROM temp_orders")

    df_products = pd.DataFrame(product)
    con.register("temp_products", df_products)
    con.execute("CREATE OR REPLACE TABLE staging_products AS SELECT * FROM temp_products")

    con.close()