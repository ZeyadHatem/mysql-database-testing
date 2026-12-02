-- ID: TC-INT-06
-- Title: film_text (used for search) has the same title as film
-- Type: Integrity (cross-table consistency)
-- Expect: no rows

SELECT f.film_id, f.title, t.title AS search_title
FROM film f
LEFT JOIN film_text t ON t.film_id = f.film_id
WHERE t.film_id IS NULL OR t.title <> f.title;
