-- ID: TC-BR-02
-- Title: A film is never returned before it was rented
-- Type: Business rule (dates)
-- Expect: no rows

SELECT rental_id, rental_date, return_date
FROM rental
WHERE return_date < rental_date;
