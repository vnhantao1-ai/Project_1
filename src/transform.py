from extract import customers, orders, products
def clean_customers_data(customers):
    seen_id = set()
    cleaned_list = []
    for row in customers:
        # bỏ khoảng trắng của name trong customers
        name = row['name'].strip()
        name = ' '.join(name.split())
        row['name'] = name
        #chuẩn hoá chuỗi ở city
        city = row['city'].strip()
        city = city.upper()
        row['city'] = city
        # xoá bỏ các id lặp
        cust_id = row.get('customer_id')
        if cust_id is not None and cust_id not in seen_id:
            seen_id.add(cust_id)
            cleaned_list.append(row)

    return cleaned_list

def clean_orders_data(orders):
    seen_order = set()
    cleaned_list = []
    for row in orders:
        if int(row['quantity']) > 0 and row['order_id'] not in seen_order:
            seen_order.add(row['order_id'])
            cleaned_list.append(row)

    return cleaned_list

clean_customers = clean_customers_data(customers)
clean_orders = clean_orders_data(orders)
clean_products = products