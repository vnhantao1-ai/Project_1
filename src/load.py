import duckdb
import pandas as pd
from transform import clean_customers, clean_orders, clean_products

con = duckdb.connect("sql/warehouse/ecommerce.duckdb")

df_customers = pd.DataFrame(clean_customers)
con.register("temp_customers", df_customers)
con.execute("CREATE OR REPLACE TABLE staging_customers AS SELECT * FROM temp_customers")

df_orders = pd.DataFrame(clean_orders)
con.register("temp_orders", df_orders)
con.execute("CREATE OR REPLACE TABLE staging_orders AS SELECT * FROM temp_orders")

df_products = pd.DataFrame(clean_products)
con.register("temp_products", df_products)
con.execute("CREATE OR REPLACE TABLE staging_products AS SELECT * FROM temp_products")

result = con.execute("SELECT COUNT(*) FROM staging_customers").fetchone()
print("Số dòng staging_customers:", result[0])

con.close()