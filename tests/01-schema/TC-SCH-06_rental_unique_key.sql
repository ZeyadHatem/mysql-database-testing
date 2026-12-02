-- ID: TC-SCH-06
-- Title: The same copy cannot be rented twice by the same customer at the same moment
-- Type: Schema
-- Expect: no rows
-- Why: the unique key (rental_date, inventory_id, customer_id) blocks double rentals.

SELECT 'rental has no unique key on rental_date + inventory_id + customer_id' AS problem
FROM information_schema.statistics
WHERE table_schema = 'sakila'
  AND table_name = 'rental'
  AND index_name = 'rental_date'
  AND non_unique = 0
HAVING COUNT(*) <> 3;
