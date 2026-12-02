-- ID: TC-TRG-03
-- Title: A new customer gets a create_date automatically (trigger customer_create_date)
-- Type: Trigger
-- Expect: no rows

START TRANSACTION;
INSERT INTO customer (store_id, first_name, last_name, email, address_id, active)
VALUES (1, 'TRIGGER', 'TEST', 'trigger.test@example.com', 1, 1);

SELECT 'create_date was not filled' AS problem
FROM customer
WHERE email = 'trigger.test@example.com' AND create_date IS NULL;
ROLLBACK;
