-- ID: TC-BR-09
-- Title: The same copy is never out with two customers at the same time
-- Type: Business rule (state)
-- Expect: no rows

SELECT inventory_id, COUNT(*) AS open_rentals
FROM rental
WHERE return_date IS NULL
GROUP BY inventory_id
HAVING COUNT(*) > 1;
