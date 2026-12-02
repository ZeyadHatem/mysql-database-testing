-- ID: TC-FN-02
-- Title: get_customer_balance() never returns a negative balance
-- Type: Function
-- Expect: no rows
-- Defect: DEF-05

SELECT customer_id, get_customer_balance(customer_id, NOW()) AS balance
FROM customer
WHERE get_customer_balance(customer_id, NOW()) < 0;
