-- Sample data for ecommerce_db.
-- Run database/schema.sql before running this file.
USE ecommerce_db;

INSERT INTO customers (customer_id, first_name, last_name, email, phone, city) VALUES
(1, 'Rahul', 'Kumar', 'rahul.kumar@example.com', '9876543210', 'Chennai'),
(2, 'Priya', 'Sharma', 'priya.sharma@example.com', '9876543211', 'Bengaluru'),
(3, 'Arun', 'Raj', 'arun.raj@example.com', '9876543212', 'Hyderabad'),
(4, 'Sneha', 'Reddy', 'sneha.reddy@example.com', '9876543213', 'Chennai'),
(5, 'Karthik', 'Rao', 'karthik.rao@example.com', '9876543214', 'Coimbatore'),
(6, 'Divya', 'Menon', 'divya.menon@example.com', '9876543215', 'Kochi'),
(7, 'Vignesh', 'Kumar', 'vignesh.kumar@example.com', '9876543216', 'Madurai'),
(8, 'Ananya', 'Das', 'ananya.das@example.com', '9876543217', 'Bengaluru'),
(9, 'Faiz', 'Mohammed', 'faiz.mohammed@example.com', '9876543218', 'Chennai'),
(10, 'Meera', 'Iyer', 'meera.iyer@example.com', '9876543219', 'Pune'),
(11, 'Nila', 'Sundar', 'nila.sundar@example.com', '9876543220', 'Salem');

INSERT INTO categories (category_id, category_name, description) VALUES
(1, 'Electronics', 'Computers, phones, and electronic devices'),
(2, 'Clothing', 'Everyday clothing and apparel'),
(3, 'Books', 'Technology and general reading books'),
(4, 'Accessories', 'Useful add-ons and everyday accessories');

INSERT INTO products (product_id, product_name, sku, price, category_id) VALUES
(101, 'Laptop', 'ELEC-001', 55000.00, 1),
(102, 'Smartphone', 'ELEC-002', 25000.00, 1),
(103, 'Headphones', 'ELEC-003', 1999.00, 1),
(104, 'Mechanical Keyboard', 'ELEC-004', 1499.00, 1),
(201, 'T-Shirt', 'CLTH-001', 799.00, 2),
(202, 'Jeans', 'CLTH-002', 1499.00, 2),
(203, 'Hoodie', 'CLTH-003', 1899.00, 2),
(301, 'Java Programming Book', 'BOOK-001', 699.00, 3),
(302, 'SQL for Beginners', 'BOOK-002', 599.00, 3),
(303, 'Clean Code', 'BOOK-003', 899.00, 3),
(401, 'Wireless Mouse', 'ACCS-001', 999.00, 4),
(402, 'Backpack', 'ACCS-002', 1599.00, 4),
(403, 'USB-C Hub', 'ACCS-003', 1299.00, 4);

INSERT INTO orders (order_id, customer_id, order_date, order_status, shipping_city) VALUES
(1001, 1, '2026-10-05 10:15:00', 'delivered', 'Chennai'),
(1002, 2, '2026-10-06 11:30:00', 'delivered', 'Bengaluru'),
(1003, 1, '2026-10-10 14:20:00', 'delivered', 'Chennai'),
(1004, 3, '2026-10-12 09:45:00', 'shipped', 'Hyderabad'),
(1005, 4, '2026-10-14 16:10:00', 'delivered', 'Chennai'),
(1006, 5, '2026-10-15 12:05:00', 'cancelled', 'Coimbatore'),
(1007, 6, '2026-10-18 13:25:00', 'delivered', 'Kochi'),
(1008, 7, '2026-10-20 17:40:00', 'processing', 'Madurai'),
(1009, 8, '2026-10-22 10:50:00', 'delivered', 'Bengaluru'),
(1010, 9, '2026-10-25 15:15:00', 'delivered', 'Chennai'),
(1011, 2, '2026-11-01 09:10:00', 'delivered', 'Bengaluru'),
(1012, 3, '2026-11-03 11:55:00', 'delivered', 'Hyderabad'),
(1013, 4, '2026-11-04 14:35:00', 'pending', 'Chennai'),
(1014, 5, '2026-11-08 16:25:00', 'delivered', 'Coimbatore'),
(1015, 1, '2026-11-10 12:45:00', 'delivered', 'Chennai'),
(1016, 6, '2026-11-12 10:05:00', 'shipped', 'Kochi'),
(1017, 8, '2026-11-15 13:50:00', 'delivered', 'Bengaluru'),
(1018, 9, '2026-11-18 18:15:00', 'delivered', 'Chennai'),
(1019, 10, '2026-11-20 08:40:00', 'delivered', 'Pune'),
(1020, 7, '2026-11-21 19:00:00', 'cancelled', 'Madurai');

-- unit_price is the price at the time of purchase (a historical snapshot).
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1001, 101, 1, 55000.00),
(2, 1001, 401, 1, 999.00),
(3, 1002, 102, 1, 25000.00),
(4, 1002, 103, 1, 1999.00),
(5, 1003, 301, 2, 699.00),
(6, 1003, 302, 1, 599.00),
(7, 1004, 101, 1, 55000.00),
(8, 1004, 402, 1, 1599.00),
(9, 1005, 202, 2, 1499.00),
(10, 1005, 201, 1, 799.00),
(11, 1006, 102, 1, 25000.00),
(12, 1007, 103, 1, 1999.00),
(13, 1007, 203, 1, 1899.00),
(14, 1008, 401, 2, 999.00),
(15, 1008, 104, 1, 1499.00),
(16, 1009, 303, 1, 899.00),
(17, 1009, 301, 1, 699.00),
(18, 1010, 101, 1, 55000.00),
(19, 1011, 402, 1, 1599.00),
(20, 1011, 201, 2, 799.00),
(21, 1012, 102, 1, 25000.00),
(22, 1012, 302, 2, 599.00),
(23, 1013, 104, 1, 1499.00),
(24, 1014, 202, 1, 1499.00),
(25, 1014, 203, 1, 1899.00),
(26, 1015, 103, 2, 1999.00),
(27, 1015, 401, 1, 999.00),
(28, 1016, 101, 1, 55000.00),
(29, 1016, 104, 1, 1499.00),
(30, 1017, 301, 1, 699.00),
(31, 1017, 303, 1, 899.00),
(32, 1018, 102, 1, 25000.00),
(33, 1018, 402, 1, 1599.00),
(34, 1019, 402, 1, 1599.00),
(35, 1019, 201, 1, 799.00),
(36, 1020, 401, 1, 999.00),
(37, 1020, 203, 1, 1899.00);

INSERT INTO payments (payment_id, order_id, payment_date, amount, payment_method, payment_status, transaction_reference) VALUES
(5001, 1001, '2026-10-05 10:16:00', 55999.00, 'upi', 'completed', 'TXN-1001-A'),
(5002, 1002, '2026-10-06 11:31:00', 26999.00, 'card', 'completed', 'TXN-1002-A'),
(5003, 1003, '2026-10-10 14:21:00', 1997.00, 'upi', 'completed', 'TXN-1003-A'),
(5004, 1004, '2026-10-12 09:46:00', 56599.00, 'net_banking', 'pending', 'TXN-1004-A'),
(5005, 1005, '2026-10-14 16:11:00', 3797.00, 'card', 'completed', 'TXN-1005-A'),
(5006, 1006, '2026-10-15 12:06:00', 25000.00, 'upi', 'failed', 'TXN-1006-A'),
(5007, 1007, '2026-10-18 13:26:00', 3898.00, 'cash_on_delivery', 'completed', 'TXN-1007-A'),
(5008, 1008, '2026-10-20 17:41:00', 3497.00, 'upi', 'pending', 'TXN-1008-A'),
(5009, 1009, '2026-10-22 10:51:00', 1598.00, 'card', 'failed', 'TXN-1009-A'),
(5010, 1009, '2026-10-22 10:55:00', 1598.00, 'card', 'completed', 'TXN-1009-B'),
(5011, 1010, '2026-10-25 15:16:00', 55000.00, 'net_banking', 'completed', 'TXN-1010-A'),
(5012, 1011, '2026-11-01 09:11:00', 3197.00, 'upi', 'completed', 'TXN-1011-A'),
(5013, 1012, '2026-11-03 11:56:00', 26198.00, 'card', 'completed', 'TXN-1012-A'),
(5014, 1013, '2026-11-04 14:36:00', 1499.00, 'upi', 'pending', 'TXN-1013-A'),
(5015, 1014, '2026-11-08 16:26:00', 3398.00, 'cash_on_delivery', 'completed', 'TXN-1014-A'),
(5016, 1015, '2026-11-10 12:46:00', 4997.00, 'upi', 'completed', 'TXN-1015-A'),
(5017, 1016, '2026-11-12 10:06:00', 56499.00, 'net_banking', 'pending', 'TXN-1016-A'),
(5018, 1017, '2026-11-15 13:51:00', 1598.00, 'card', 'completed', 'TXN-1017-A'),
(5019, 1018, '2026-11-18 18:16:00', 26599.00, 'upi', 'completed', 'TXN-1018-A'),
(5020, 1019, '2026-11-20 08:41:00', 2398.00, 'cash_on_delivery', 'completed', 'TXN-1019-A'),
(5021, 1020, '2026-11-21 19:01:00', 2898.00, 'card', 'failed', 'TXN-1020-A');

INSERT INTO inventory (product_id, quantity_available, reorder_level) VALUES
(101, 4, 2),
(102, 8, 5),
(103, 6, 5),
(104, 3, 5),
(201, 20, 8),
(202, 7, 5),
(203, 4, 5),
(301, 12, 5),
(302, 2, 5),
(303, 9, 5),
(401, 5, 5),
(402, 1, 4),
(403, 3, 5);

-- Quick sanity checks: expected row counts are 11 customers, 4 categories,
-- 13 products, 20 orders, 37 order items, 21 payment attempts, and 13 inventory rows.
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'inventory', COUNT(*) FROM inventory;
