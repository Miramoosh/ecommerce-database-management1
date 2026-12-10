-- 04: CTEs, window functions, ranking, and subqueries
-- Requires MySQL 8.0+
USE ecommerce_db;

-- 1. Use a CTE to calculate delivered revenue by month.
WITH monthly_sales AS (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders AS o
    INNER JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT sales_month, revenue
FROM monthly_sales
ORDER BY sales_month;

-- 2. Rank products by delivered sales revenue.
WITH product_sales AS (
    SELECT p.product_id,
           p.product_name,
           COALESCE(SUM(
               CASE WHEN o.order_status = 'delivered'
                    THEN oi.quantity * oi.unit_price
                    ELSE 0 END
           ), 0) AS revenue
    FROM products AS p
    LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
    LEFT JOIN orders AS o ON o.order_id = oi.order_id
    GROUP BY p.product_id, p.product_name
)
SELECT product_id,
       product_name,
       revenue,
       DENSE_RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM product_sales
ORDER BY revenue_rank, product_name;

-- 3. Find each customer's delivered spend and rank customers by spend.
WITH customer_spend AS (
    SELECT c.customer_id,
           CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
           COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS delivered_spend
    FROM customers AS c
    LEFT JOIN orders AS o
        ON o.customer_id = c.customer_id AND o.order_status = 'delivered'
    LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT customer_id,
       customer_name,
       delivered_spend,
       DENSE_RANK() OVER (ORDER BY delivered_spend DESC) AS spend_rank
FROM customer_spend
ORDER BY spend_rank, customer_name;

-- 4. Find the second-highest distinct product price.
SELECT MAX(price) AS second_highest_price
FROM products
WHERE price < (SELECT MAX(price) FROM products);

-- 5. Show a running total of monthly delivered revenue.
WITH monthly_sales AS (
    SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders AS o
    INNER JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT sales_month,
       revenue,
       SUM(revenue) OVER (ORDER BY sales_month) AS running_revenue
FROM monthly_sales
ORDER BY sales_month;

-- 6. Rank products by price within each category.
SELECT c.category_name,
       p.product_name,
       p.price,
       ROW_NUMBER() OVER (
           PARTITION BY c.category_id ORDER BY p.price DESC
       ) AS price_position_in_category
FROM products AS p
INNER JOIN categories AS c ON c.category_id = p.category_id
ORDER BY c.category_name, price_position_in_category;
