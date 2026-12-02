-- ID: TC-CON-06
-- Title: A valid new customer is saved with all its values (positive test)
-- Type: Constraint (positive insert)
-- Expect: no rows
-- Note: the insert is rolled back at the end.

START TRANSACTION;
INSERT INTO customer (store_id, first_name, last_name, email, address_id, active)
VALUES (1, 'OMAR', 'HASSAN', 'omar.hassan@example.com', 1, 1);

SELECT 'new customer was not saved correctly' AS problem
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1 FROM customer
    WHERE email = 'omar.hassan@example.com'
      AND first_name = 'OMAR'
      AND active = 1
);
ROLLBACK;
