-- ID: TC-BR-01
-- Title: Every payment amount is greater than zero
-- Type: Business rule (validity)
-- Expect: no rows
-- Defect: DEF-01

SELECT payment_id, customer_id, rental_id, amount
FROM payment
WHERE amount <= 0;
