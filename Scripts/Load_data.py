import csv
import sqlite3

# Connect to the database
connection = sqlite3.connect("Database/sales.db")

# Create a cursor
cursor = connection.cursor()

# Create the sales table
cursor.execute("""
CREATE TABLE IF NOT EXISTS sales (
    order_id INTEGER,
    date TEXT,
    product TEXT,
    category TEXT,
    quantity INTEGER,
    price REAL,
    customer TEXT
)
""")

# Read the CSV file
with open("Data/Sales.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        cursor.execute("""
        INSERT INTO sales
        VALUES (?, ?, ?, ?, ?, ?, ?)
        """, (
            row["OrderID"],
            row["Date"],
            row["Product"],
            row["Category"],
            row["Quantity"],
            row["Price"],
            row["Customer"]
        ))

# Save the changes
connection.commit()

# Close the database
connection.close()

print("Data loaded successfully!")