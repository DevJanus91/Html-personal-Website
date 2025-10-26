-- SQL BETWEEN Examples - Demonstrating Inclusive Behavior

-- Sample data that might exist in tblOrderDetail
-- Quantity values: 0, 1, 2, 5, 8, 10, 11, 15

-- Your query: BETWEEN 1 AND 10 (INCLUSIVE)
SELECT * FROM tblOrderDetail WHERE quantity BETWEEN 1 AND 10;
-- This will return records with quantity: 1, 2, 5, 8, 10
-- It INCLUDES both 1 and 10

-- Equivalent query using >= and <=
SELECT * FROM tblOrderDetail WHERE quantity >= 1 AND quantity <= 10;
-- Same result: 1, 2, 5, 8, 10

-- If you wanted EXCLUSIVE (not including the boundaries)
SELECT * FROM tblOrderDetail WHERE quantity > 1 AND quantity < 10;
-- This would return: 2, 5, 8 (excludes 1 and 10)

-- Other BETWEEN examples:
SELECT * FROM tblOrderDetail WHERE quantity BETWEEN 5 AND 5;
-- This returns records where quantity = 5 (still inclusive!)

SELECT * FROM tblOrderDetail WHERE quantity BETWEEN 10 AND 1;
-- This returns NO records (invalid range - lower bound must be <= upper bound)
