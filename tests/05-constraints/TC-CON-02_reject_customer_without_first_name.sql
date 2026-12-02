-- ID: TC-CON-02
-- Title: The database rejects a customer with no first name
-- Type: Constraint (NOT NULL)
-- Expect: error
-- Error: 1048 (column cannot be null)

START TRANSACTION;
INSERT INTO customer (store_id, first_name, last_name, email, address_id, active)
VALUES (1, NULL, 'HASSAN', 'no.name@example.com', 1, 1);
ROLLBACK;
