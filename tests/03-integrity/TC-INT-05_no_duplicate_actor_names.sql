-- ID: TC-INT-05
-- Title: No two actors have the same first and last name
-- Type: Integrity (duplicates)
-- Expect: no rows
-- Defect: DEF-04

SELECT first_name, last_name, COUNT(*) AS actors
FROM actor
GROUP BY first_name, last_name
HAVING COUNT(*) > 1;
