-- 05: Views and query-plan inspection
USE ecommerce_db;

-- Create a reusable view that summarizes each order's item total.
CREATE OR REPLACE VIEW v_order_summary AS
SELECT o.order_id,
       o.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       o.order_date,
       o.order_status,
       SUM(oi.quantity * oi.unit_price) AS order_item_total
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id,
         o.customer_id,
         c.first_name,
         c.last_name,
         o.order_date,
         o.order_status;

-- Query the view just like a table.
SELECT *
FROM v_order_summary
ORDER BY order_date DESC;

-- Review the execution plan. Compare before/after adding indexes only if
-- you are experimenting on a larger dataset; this sample is intentionally small.
EXPLAIN
SELECT order_id, order_date, order_status
FROM orders
WHERE customer_id = 1
ORDER BY order_date;

EXPLAIN
SELECT order_id, payment_status, amount
FROM payments
WHERE order_id = 1009 AND payment_status = 'completed';
