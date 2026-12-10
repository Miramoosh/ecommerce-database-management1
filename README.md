# E-Commerce Database Management System (MySQL)

A relational database project for a small e-commerce platform. It models customers, product categories, products, orders, order items, payment attempts, and inventory. The project demonstrates relational database design and practical SQL queries for common business questions.

## Features

- Seven related tables with primary keys and foreign keys.
- Constraints for required fields, unique values, valid statuses, quantities, and prices.
- Sample data for customers, products, orders, payments, and inventory.
- SQL examples covering filtering, sorting, joins, aggregations, subqueries, CTEs, and window functions.
- A reusable order-summary view, query-plan inspection with `EXPLAIN`, and a transaction/rollback example.
- An ER diagram written in Mermaid: [`docs/erd.md`](docs/erd.md).

## Technology

- MySQL 8.0.16 or later
- SQL
- MySQL Workbench or MySQL command-line client

MySQL 8.0 is recommended because the advanced query examples use common table expressions and window functions. The schema uses `CHECK` constraints, which are enforced in MySQL 8.0.16 and later.

## Project structure

```text
ecommerce-database-management/
├── README.md
├── database/
│   └── schema.sql
├── data/
│   └── seed_data.sql
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_joins.sql
│   ├── 03_aggregations.sql
│   ├── 04_advanced_sql.sql
│   ├── 05_views_and_indexes.sql
│   └── 06_transactions.sql
└── docs/
    └── erd.md
```

## How to run

Run the scripts in this order:

1. `database/schema.sql` — creates `ecommerce_db` and the seven tables.
2. `data/seed_data.sql` — inserts the sample records.
3. Run the files in `queries/` individually to explore the examples.

### Using the MySQL command line

From the project root, run:

```bash
mysql -u root -p < database/schema.sql
mysql -u root -p < data/seed_data.sql
```

Then connect to MySQL and run an individual query file, for example:

```bash
mysql -u root -p ecommerce_db < queries/02_joins.sql
```

You can also open each `.sql` file in MySQL Workbench and execute it. Make sure your MySQL server is running and use an account allowed to create databases and tables.

> The schema uses `CREATE TABLE IF NOT EXISTS` so it can be run more than once without dropping existing tables. If you change the structure while experimenting, update the schema deliberately; this project does not automatically delete existing data.

## Example business questions

The query files show how to answer questions such as:

1. Which products cost more than ₹1,000?
2. Which customers have never placed an order?
3. Which products have never been ordered?
4. What is the delivered sales revenue for each product?
5. What is the average value of a delivered order?
6. Which customers have placed multiple orders?
7. What are the monthly delivered sales totals?
8. Which products are at or below their inventory reorder level?
9. How do products rank by delivered sales revenue?
10. What is the running total of monthly delivered revenue?

## Data and metric definitions

- `order_items.unit_price` stores the product price at the time of purchase. This preserves historical order values if the product's current catalog price changes later.
- Queries labelled as *delivered sales revenue* calculate `quantity * unit_price` for items in orders whose status is `delivered`. They do not sum payment attempts.
- `payments` stores payment attempts. An order can have more than one attempt, for example when a first attempt fails and a retry succeeds. Do not sum all attempts as revenue because that can double-count failed or retried payments.
- The inventory table is a simplified one-row-per-product stock model. It does not track warehouses or stock movement history.

## Database design decisions

- `order_items` resolves the many-to-many relationship between orders and products.
- `payments` is separate from `orders` so payment attempts and their statuses can be tracked independently.
- `inventory.product_id` is both its primary key and a foreign key to `products`, enforcing one inventory row per product in this simplified design.
- Foreign keys use restrictive delete behavior to prevent accidental deletion of referenced business records.
- Supporting indexes are created for commonly joined and filtered columns. Use `EXPLAIN` to inspect query plans; with this small sample dataset, performance differences may not be measurable.

## Possible future improvements

- Add addresses, shipments, coupons, returns, and product reviews.
- Track inventory movements instead of storing only the current quantity.
- Add database roles and permissions for application users.
- Connect the schema to a Java Spring Boot REST API.
- Add automated tests and a larger generated dataset for query-performance experiments.

## Author

Add your name and GitHub profile here before publishing.

## License

This project is shared for learning and portfolio demonstration. Add a license file if you want to specify reuse permissions.
