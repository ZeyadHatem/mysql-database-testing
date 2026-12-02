-- ID: TC-INT-03
-- Title: A payment is made by the same customer who rented the film
-- Type: Integrity (cross-table consistency)
-- Expect: no rows

SELECT p.payment_id, p.customer_id AS paid_by, r.customer_id AS rented_by
FROM payment p
JOIN rental r ON r.rental_id = p.rental_id
WHERE p.customer_id <> r.customer_id;
