from extract import extract
from transform import clean_customers_data, clean_orders_data
from load import load

def main():
    print("1. Starting Extract...")
    customers = extract("data/raw/customers.csv")
    orders = extract("data/raw/orders.csv")
    products = extract("data/raw/products.csv")

    print("2. Starting Transform...")
    clean_customers = clean_customers_data(customers)
    clean_orders = clean_orders_data(orders)
    clean_products = products

    print("3. Starting Load...")
    load(clean_customers, clean_orders, clean_products)

    print("=== PIPELINE SUCCESS ===")

if __name__ == "__main__":
    main()