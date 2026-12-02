-- ID: TC-BR-06
-- Title: Customer emails look like real email addresses
-- Type: Business rule (format)
-- Expect: no rows

SELECT customer_id, email
FROM customer
WHERE email IS NULL OR email NOT LIKE '%_@_%._%';
