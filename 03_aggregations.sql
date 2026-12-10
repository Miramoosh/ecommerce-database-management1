-- 03: GROUP BY, HAVING, and business metrics
USE ecommerce_db;

-- 1. Count products in each category, including categories with zero products.
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories AS c
LEFT JOIN products AS p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY product_count DESC;

-- 2. Calculate delivered sales revenue by product.
-- Revenue here means quantity * purchase-time unit_price for delivered orders.
SELECT p.product_id,
       p.product_name,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * oi.unit_price) AS sales_revenue
FROM products AS p
INNER JOIN order_items AS oi ON oi.product_id = p.product_id
INNER JOIN orders AS o ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY p.product_id, p.product_name
ORDER BY sales_revenue DESC;

-- 3. Find customers who have placed more than one order.
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(o.order_id) AS order_count
FROM customers AS c
INNER JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 1
ORDER BY order_count DESC;

-- 4. Calculate average order value for delivered orders.
SELECT AVG(order_total) AS average_delivered_order_value
FROM (
    SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders AS o
    INNER JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id
) AS delivered_order_totals;

-- 5. Calculate monthly delivered sales revenue.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders AS o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 6. Find inventory items at or below their reorder level.
SELECT p.product_name,
       i.quantity_available,
       i.reorder_level
FROM inventory AS i
INNER JOIN products AS p ON p.product_id = i.product_id
WHERE i.quantity_available <= i.reorder_level
ORDER BY i.quantity_available;

-- 7. Show the number of orders by status.
SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;
