-- ID: TC-CON-05
-- Title: The same rental (same moment, copy and customer) cannot be inserted twice
-- Type: Constraint (unique key)
-- Expect: error
-- Error: 1062 (duplicate entry)
-- Note: a trigger sets rental_date to NOW(), so both rows are inserted in ONE statement
--       to give them the exact same rental_date.

START TRANSACTION;
INSERT INTO rental (rental_date, inventory_id, customer_id, staff_id)
SELECT NOW(), 1, 1, 1
UNION ALL
SELECT NOW(), 1, 1, 1;
ROLLBACK;
