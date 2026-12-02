-- ID: TC-CNT-01
-- Title: Main tables have the expected number of rows after loading
-- Type: Completeness
-- Expect: no rows
-- Why: a wrong count means the data load lost or duplicated rows.

SELECT 'customer' AS table_name, COUNT(*) AS actual, 599 AS expected FROM customer HAVING COUNT(*) <> 599
UNION ALL
SELECT 'film', COUNT(*), 1000 FROM film HAVING COUNT(*) <> 1000
UNION ALL
SELECT 'inventory', COUNT(*), 4581 FROM inventory HAVING COUNT(*) <> 4581
UNION ALL
SELECT 'rental', COUNT(*), 16044 FROM rental HAVING COUNT(*) <> 16044
UNION ALL
SELECT 'payment', COUNT(*), 16044 FROM payment HAVING COUNT(*) <> 16044;
