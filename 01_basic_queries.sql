-- 01: Basic filtering, sorting, and aggregate functions
USE ecommerce_db;

-- 1. Display customer names and email addresses.
SELECT first_name, last_name, email
FROM customers
ORDER BY first_name;

-- 2. Find products priced above 1,000.
SELECT product_id, product_name, price
FROM products
WHERE price > 1000
ORDER BY price DESC;

-- 3. Find products whose names contain the word 'book'.
SELECT product_name, price
FROM products
WHERE product_name LIKE '%book%';

-- 4. Show the five most expensive products.
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 5;

-- 5. Count the number of customers.
SELECT COUNT(*) AS total_customers
FROM customers;

-- 6. List the different cities in which customers live.
SELECT DISTINCT city
FROM customers
ORDER BY city;
