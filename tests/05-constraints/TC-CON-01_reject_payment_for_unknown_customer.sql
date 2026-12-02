-- ID: TC-CON-01
-- Title: The database rejects a payment for a customer that does not exist
-- Type: Constraint (foreign key)
-- Expect: error
-- Error: 1452 (foreign key fails)
-- Note: everything runs inside a transaction and is rolled back, so no data changes.

START TRANSACTION;
INSERT INTO payment (customer_id, staff_id, rental_id, amount, payment_date)
VALUES (60000, 1, NULL, 5.00, NOW());   -- 60000 fits the column type but is not a customer
ROLLBACK;
