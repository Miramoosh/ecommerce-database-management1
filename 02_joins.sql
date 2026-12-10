-- 02: INNER JOIN, LEFT JOIN, and multi-table joins
USE ecommerce_db;

-- 1. Display every product with its category name.
SELECT p.product_id, p.product_name, p.price, c.category_name
FROM products AS p
INNER JOIN categories AS c ON c.category_id = p.category_id
ORDER BY c.category_name, p.product_name;

-- 2. Display each order with the customer's name and order status.
SELECT o.order_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       o.order_date,
       o.order_status,
       o.shipping_city
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
ORDER BY o.order_date;

-- 3. Calculate each order's item total (not the payment total).
SELECT o.order_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       SUM(oi.quantity * oi.unit_price) AS order_item_total
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.first_name, c.last_name
ORDER BY o.order_id;

-- 4. Find customers who have never placed an order.
SELECT c.customer_id, c.first_name, c.last_name, c.email
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 5. Find products that have never appeared in an order.
SELECT p.product_id, p.product_name
FROM products AS p
LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
WHERE oi.order_item_id IS NULL;

-- 6. Show all payment attempts with the related order and customer.
SELECT pay.payment_id,
       pay.order_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       pay.amount,
       pay.payment_method,
       pay.payment_status
FROM payments AS pay
INNER JOIN orders AS o ON o.order_id = pay.order_id
INNER JOIN customers AS c ON c.customer_id = o.customer_id
ORDER BY pay.order_id, pay.payment_date;
