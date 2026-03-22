-- ============================================================
-- SQL Sales Data Analysis Project
-- File: queries.sql
-- Description: All analysis queries with explanations
-- Run schema.sql first to create and populate the tables.
-- ============================================================


-- ============================================================
-- SECTION 1: BASIC QUERIES
-- ============================================================

-- 1.1 View all records in the orders table
-- This is the most basic query — it returns every row and column.
SELECT *
FROM orders;


-- 1.2 View all customers
SELECT *
FROM customers;


-- 1.3 View all products
SELECT *
FROM products;


-- 1.4 Filter orders where sales amount is greater than $100
-- WHERE lets us apply a condition to filter results.
SELECT order_id,
       customer_id,
       sales,
       order_date
FROM orders
WHERE sales > 100;


-- 1.5 Filter orders from the Electronics category
-- We join products here to access the category column.
SELECT o.order_id,
       p.product_name,
       p.category,
       o.sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE p.category = 'Electronics';


-- 1.6 Sort all orders by sales amount (highest first)
-- ORDER BY with DESC gives us descending order.
SELECT order_id,
       customer_id,
       sales,
       order_date
FROM orders
ORDER BY sales DESC;


-- 1.7 Show the 10 most recent orders
-- Combining ORDER BY with LIMIT to get the latest entries.
SELECT order_id,
       customer_id,
       sales,
       order_date
FROM orders
ORDER BY order_date DESC
LIMIT 10;


-- ============================================================
-- SECTION 2: AGGREGATE FUNCTIONS
-- ============================================================

-- 2.1 Total revenue across all orders
-- SUM() adds up all values in the sales column.
SELECT SUM(sales) AS total_revenue
FROM orders;


-- 2.2 Average order value
-- AVG() calculates the mean of all sales values.
SELECT ROUND(AVG(sales), 2) AS average_order_value
FROM orders;


-- 2.3 Total quantity of items sold
-- SUM() works on any numeric column, not just sales.
SELECT SUM(quantity) AS total_items_sold
FROM orders;


-- 2.4 Count of total orders placed
-- COUNT() counts the number of rows.
SELECT COUNT(order_id) AS total_orders
FROM orders;


-- 2.5 Highest and lowest single-order sales values
-- MAX() and MIN() find the extremes in a column.
SELECT MAX(sales) AS highest_order,
       MIN(sales) AS lowest_order
FROM orders;


-- ============================================================
-- SECTION 3: GROUP BY QUERIES
-- ============================================================

-- 3.1 Total sales per customer
-- GROUP BY collapses all rows for each customer into one summary row.
SELECT c.customer_name,
       COUNT(o.order_id)      AS total_orders,
       SUM(o.sales)           AS total_spent,
       ROUND(AVG(o.sales), 2) AS avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;


-- 3.2 Total sales by product category
-- This tells us which category drives the most revenue.
SELECT p.category,
       COUNT(o.order_id) AS total_orders,
       SUM(o.quantity)   AS total_items_sold,
       SUM(o.sales)      AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;


-- 3.3 Number of orders per month
-- DATE_FORMAT extracts the month and year from order_date.
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       COUNT(order_id)                  AS total_orders,
       SUM(sales)                       AS monthly_revenue
FROM orders
GROUP BY month
ORDER BY month ASC;


-- ============================================================
-- SECTION 4: ADVANCED BEGINNER QUERIES
-- ============================================================

-- 4.1 Top 5 customers by total sales
-- LIMIT 5 restricts results after ordering by total_spent.
SELECT c.customer_name,
       SUM(o.sales) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;


-- 4.2 Top 5 best-selling products by revenue
SELECT p.product_name,
       p.category,
       SUM(o.quantity) AS total_qty_sold,
       SUM(o.sales)    AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;


-- 4.3 Monthly sales trend analysis
-- Shows how revenue changes month over month.
SELECT DATE_FORMAT(order_date, '%B %Y') AS month,
       COUNT(order_id)                  AS num_orders,
       SUM(quantity)                    AS items_sold,
       ROUND(SUM(sales), 2)             AS total_revenue,
       ROUND(AVG(sales), 2)             AS avg_order_value
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY DATE_FORMAT(order_date, '%Y-%m') ASC;


-- 4.4 Customers who placed more than 2 orders
-- HAVING is like WHERE but filters after grouping.
SELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       SUM(o.sales)      AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING order_count > 2
ORDER BY order_count DESC;


-- 4.5 Revenue contribution (%) by category
-- Uses a subquery to calculate each category's share of total revenue.
SELECT p.category,
       ROUND(SUM(o.sales), 2)                                       AS category_revenue,
       ROUND(SUM(o.sales) / (SELECT SUM(sales) FROM orders) * 100, 1) AS revenue_percentage
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- ============================================================
-- SECTION 5: JOIN QUERIES
-- ============================================================

-- 5.1 Full order details — joining all three tables
-- This combines order, customer, and product info in one result.
SELECT o.order_id,
       c.customer_name,
       p.product_name,
       p.category,
       o.quantity,
       o.sales,
       o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products  p ON o.product_id  = p.product_id
ORDER BY o.order_date ASC;


-- 5.2 All customers and their orders (including customers with no orders)
-- LEFT JOIN returns all customers even if they haven't placed an order.
SELECT c.customer_id,
       c.customer_name,
       COUNT(o.order_id) AS total_orders,
       COALESCE(SUM(o.sales), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;


-- 5.3 All products and how many times each was ordered
-- LEFT JOIN ensures products with zero orders still appear.
SELECT p.product_name,
       p.category,
       p.unit_price,
       COUNT(o.order_id)     AS times_ordered,
       COALESCE(SUM(o.quantity), 0) AS total_qty_sold
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.category, p.unit_price
ORDER BY total_qty_sold DESC;


-- 5.4 Orders above the average sales value
-- Uses a subquery inside WHERE to find high-value orders.
SELECT o.order_id,
       c.customer_name,
       p.product_name,
       o.sales,
       o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products  p ON o.product_id  = p.product_id
WHERE o.sales > (SELECT AVG(sales) FROM orders)
ORDER BY o.sales DESC;


-- ============================================================
-- END OF QUERIES
-- ============================================================
