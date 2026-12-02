-- ID: TC-BR-03
-- Title: A payment is never made before the rental started
-- Type: Business rule (dates)
-- Expect: no rows

SELECT p.payment_id, p.payment_date, r.rental_date
FROM payment p
JOIN rental r ON r.rental_id = p.rental_id
WHERE p.payment_date < r.rental_date;
