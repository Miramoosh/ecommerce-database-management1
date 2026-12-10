-- 06: Transaction example
-- This example demonstrates a safe stock decrement and rollback.
-- It intentionally ends with ROLLBACK so the sample inventory is unchanged.
USE ecommerce_db;

START TRANSACTION;

UPDATE inventory
SET quantity_available = quantity_available - 1
WHERE product_id = 101
  AND quantity_available >= 1;

-- Check whether one inventory row was updated.
SELECT ROW_COUNT() AS rows_updated;
SELECT product_id, quantity_available
FROM inventory
WHERE product_id = 101;

-- Roll back the demonstration update.
ROLLBACK;

-- Verify the original quantity is restored.
SELECT product_id, quantity_available
FROM inventory
WHERE product_id = 101;

-- In a real application, validate that rows_updated = 1 and COMMIT only
-- after all related order/payment operations have succeeded.
