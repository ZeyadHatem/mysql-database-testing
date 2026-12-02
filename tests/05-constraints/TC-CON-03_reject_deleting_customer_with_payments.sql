-- ID: TC-CON-03
-- Title: A customer who has payments cannot be deleted
-- Type: Constraint (ON DELETE RESTRICT)
-- Expect: error
-- Error: 1451 (cannot delete a parent row)
-- Why: deleting the customer would leave payments that belong to nobody.

START TRANSACTION;
DELETE FROM customer WHERE customer_id = 1;
ROLLBACK;
