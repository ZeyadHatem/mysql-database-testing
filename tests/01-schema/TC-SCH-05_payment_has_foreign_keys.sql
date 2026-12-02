-- ID: TC-SCH-05
-- Title: payment is linked to customer, rental and staff with foreign keys
-- Type: Schema
-- Expect: no rows
-- Why: foreign keys stop payments that point to customers or rentals that do not exist.

SELECT 'payment is missing a foreign key' AS problem
FROM information_schema.referential_constraints
WHERE constraint_schema = 'sakila'
  AND table_name = 'payment'
  AND referenced_table_name IN ('customer', 'rental', 'staff')
HAVING COUNT(*) <> 3;
