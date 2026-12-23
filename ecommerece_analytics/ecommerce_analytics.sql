
-- =====================================================
-- PROJECT: E-Commerce Sales & Customer Analytics
-- DATABASE: ecommerce_analytics
-- TOOL: MySQL Workbench
-- =====================================================

CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

-- 1. DISPLAY ALL TABLES
SHOW TABLES;

-- 2. CUSTOMER ANALYSIS

-- Display all customers
SELECT * FROM customers;

-- Display customer names
SELECT first_name, last_name
FROM customers;

-- Find customers from Bangalore
SELECT *
FROM customers
WHERE city = 'Bangalore';

-- Display unique customer cities
SELECT DISTINCT city
FROM customers;

-- Count total customers
SELECT COUNT(*) AS total_customers
FROM customers;


-- 3. PRODUCT ANALYSIS

-- Display all products
SELECT * FROM products;

-- Find products costing more than 5000
SELECT product_name, price
FROM products
WHERE price > 5000;

-- Find the most expensive product
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 1;

-- Find the cheapest product
SELECT product_name, price
FROM products
ORDER BY price ASC
LIMIT 1;

-- Calculate average product price
SELECT AVG(price) AS average_price
FROM products;

-- Find top 5 expensive products
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 5;


-- 4. ORDER ANALYSIS

-- Display all orders
SELECT * FROM orders;

-- Count total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Calculate total order value
SELECT SUM(total_amount) AS total_revenue
FROM orders;

-- Calculate average order value
SELECT AVG(total_amount) AS average_order_value
FROM orders;

-- Count orders by status
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- Filter groups with at least 2 orders
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
HAVING COUNT(*) >= 2;


-- 5. CUSTOMER AND ORDER ANALYSIS

-- Display customers with their orders
SELECT
    customers.first_name,
    orders.order_id,
    orders.total_amount,
    orders.order_status
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- Find customers with delivered orders
SELECT
    customers.first_name,
    orders.order_status,
    orders.total_amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_status = 'Delivered';

-- Calculate customer spending
SELECT
    customers.first_name,
    SUM(orders.total_amount) AS total_spent
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.first_name
ORDER BY total_spent DESC;

-- Find customers without orders
SELECT
    customers.first_name,
    customers.email
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;


-- 6. PRODUCT SALES ANALYSIS

-- Find total quantity sold per product
SELECT
    products.product_name,
    SUM(order_items.quantity) AS total_sold
FROM products
INNER JOIN order_items
ON products.product_id = order_items.product_id
GROUP BY products.product_name
ORDER BY total_sold DESC;


-- 7. PAYMENT ANALYSIS

-- Display all payments
SELECT * FROM payments;

-- Count payments by payment method
SELECT
    payment_method,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method;

-- Analyse payment statuses
SELECT
    payment_status,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status;

-- =====================================================
-- END OF PROJECT QUERIES
-- =====================================================
