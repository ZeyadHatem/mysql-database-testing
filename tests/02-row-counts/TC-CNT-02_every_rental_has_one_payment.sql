-- ID: TC-CNT-02
-- Title: Every rental has exactly one payment
-- Type: Completeness
-- Expect: no rows
-- Why: a rental with no payment is lost money; two payments is a double charge.

SELECT r.rental_id, COUNT(p.payment_id) AS payments
FROM rental r
LEFT JOIN payment p ON p.rental_id = r.rental_id
GROUP BY r.rental_id
HAVING COUNT(p.payment_id) <> 1;
