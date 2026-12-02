-- ID: TC-BR-07
-- Title: Every film has at least one actor
-- Type: Business rule (completeness)
-- Expect: no rows
-- Defect: DEF-02

SELECT f.film_id, f.title
FROM film f
LEFT JOIN film_actor fa ON fa.film_id = f.film_id
WHERE fa.actor_id IS NULL;
