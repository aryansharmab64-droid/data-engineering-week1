# Sales Data Analysis Pipeline

A beginner-friendly data engineering project that loads sales data from a CSV file into a SQLite database using Python and analyzes it using SQL.

## Project Flow

CSV Data
↓
Python
↓
SQLite Database
↓
SQL Analysis
↓
Business Insights

## Technologies Used

- Python
- SQLite
- SQL
- CSV
- Git & GitHub

## Project Structure

DataEngineering_Week1/
│
├── Data/
│   └── Sales.csv
│
├── Scripts/
│   ├── Load_data.py
│   └── run_query.py
│
├── Database/
│   └── sales.db
│
├── Queries/
│   └── analysis.sql
│
├── README.md
└── .gitignore

## What This Project Does

1. Reads sales data from a CSV file.
2. Uses Python to load the data into SQLite.
3. Creates a sales database and table.
4. Uses SQL to analyze the data.
5. Answers business questions about sales, revenue, products, customers, and monthly performance.

## Key Results

- Total Orders: 8
- Total Units Sold: 27
- Total Revenue: ₹2,14,400
- Average Order Value: ₹26,800
- Highest Revenue Product: Laptop
- Highest Revenue Category: Electronics
- Most Units Sold: Mouse

## SQL Analysis

The project contains 10 SQL business questions covering:

- Total revenue
- Highest revenue product
- Highest revenue category
- Most units sold
- Highest-spending customer
- Total number of orders
- Average order value
- Highest-priced product
- Revenue by month
- Overall sales summary

## Learning Outcomes

- Python CSV file handling
- SQLite database creation
- Loading data into a database
- SQL SELECT queries
- SUM, COUNT and AVG
- GROUP BY
- ORDER BY
- Date-based analysis
- Basic ETL/data pipeline concepts

## Future Improvements

- Use a larger real-world dataset
- Add data validation
- Automate the ETL process
- Connect the pipeline to an API
- Add data visualization
- Move the database to a cloud platform
