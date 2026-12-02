-- ID: TC-BR-05
-- Title: Every film has an allowed rating (G, PG, PG-13, R, NC-17)
-- Type: Business rule (allowed values)
-- Expect: no rows

SELECT film_id, title, rating
FROM film
WHERE rating NOT IN ('G', 'PG', 'PG-13', 'R', 'NC-17') OR rating IS NULL;
