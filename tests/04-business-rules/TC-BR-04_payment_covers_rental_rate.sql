-- ID: TC-BR-04
-- Title: A payment is at least the film's rental rate
-- Type: Business rule (money)
-- Expect: no rows
-- Defect: DEF-01

SELECT p.payment_id, p.amount, f.rental_rate
FROM payment p
JOIN rental r    ON r.rental_id = p.rental_id
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f      ON f.film_id = i.film_id
WHERE p.amount < f.rental_rate;
