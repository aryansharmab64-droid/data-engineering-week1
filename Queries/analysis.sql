-- 1. Total Revenue
SELECT SUM(quantity * price) AS total_revenue
FROM sales;


-- 2. Highest Revenue Product
SELECT
    product,
    SUM(quantity * price) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC
LIMIT 1;


-- 3. Highest Revenue Category
SELECT
    category,
    SUM(quantity * price) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC
LIMIT 1;


-- 4. Product with Most Units Sold
SELECT
    product,
    SUM(quantity) AS total_units
FROM sales
GROUP BY product
ORDER BY total_units DESC
LIMIT 1;


-- 5. Highest Spending Customer
SELECT
    customer,
    SUM(quantity * price) AS total_spent
FROM sales
GROUP BY customer
ORDER BY total_spent DESC
LIMIT 1;


-- 6. Total Number of Orders
SELECT COUNT(*) AS total_orders
FROM sales;


-- 7. Average Order Value
SELECT
    AVG(quantity * price) AS average_order_value
FROM sales;


-- 8. Highest Priced Product
SELECT
    product,
    price
FROM sales
ORDER BY price DESC
LIMIT 1;


-- 9. Revenue by Month
SELECT
    strftime('%Y-%m', date) AS month,
    SUM(quantity * price) AS monthly_revenue
FROM sales
GROUP BY month
ORDER BY month;


-- 10. Overall Sales Summary
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(quantity * price) AS total_revenue,
    AVG(quantity * price) AS average_order_value
FROM sales;