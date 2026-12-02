-- ID: TC-BR-08
-- Title: Every address has a postal code and a phone number
-- Type: Business rule (completeness)
-- Expect: no rows
-- Defect: DEF-03

SELECT address_id, address, postal_code, phone
FROM address
WHERE postal_code IS NULL OR postal_code = ''
   OR phone IS NULL OR phone = '';
