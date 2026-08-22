import csv
def extract(file_path):
    with open(file_path, "r", encoding = "utf-8") as file:
        reader = csv.DictReader(file)
        customers = []
        for row in reader:
            customers.append(row)
        
        return customers

customers = extract("data/raw/customers.csv")
orders = extract("data/raw/orders.csv")
products = extract("data/raw/products.csv")

