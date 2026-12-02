-- ID: TC-INT-04
-- Title: No two customers share the same email
-- Type: Integrity (duplicates)
-- Expect: no rows

SELECT email, COUNT(*) AS customers
FROM customer
GROUP BY email
HAVING COUNT(*) > 1;
