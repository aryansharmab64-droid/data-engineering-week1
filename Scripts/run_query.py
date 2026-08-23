import sqlite3

connection = sqlite3.connect("Database/sales.db")

cursor = connection.cursor()

cursor.execute("""
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(quantity * price) AS total_revenue,
    AVG(quantity * price) AS average_order_value
FROM sales
""")

rows = cursor.fetchall()

for row in rows:
    print(row)

connection.close()