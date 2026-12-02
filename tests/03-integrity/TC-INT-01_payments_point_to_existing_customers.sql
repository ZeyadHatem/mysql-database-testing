-- ID: TC-INT-01
-- Title: Every payment belongs to an existing customer
-- Type: Integrity (orphan records)
-- Expect: no rows

SELECT p.payment_id, p.customer_id
FROM payment p
LEFT JOIN customer c ON c.customer_id = p.customer_id
WHERE c.customer_id IS NULL;
