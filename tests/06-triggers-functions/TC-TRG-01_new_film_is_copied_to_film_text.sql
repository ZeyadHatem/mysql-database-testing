-- ID: TC-TRG-01
-- Title: Adding a film automatically adds it to film_text (trigger ins_film)
-- Type: Trigger
-- Expect: no rows

START TRANSACTION;
INSERT INTO film (title, description, language_id) VALUES ('NILE QA TEST FILM', 'Trigger test', 1);

SELECT 'trigger ins_film did not copy the film' AS problem
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM film_text WHERE title = 'NILE QA TEST FILM');
ROLLBACK;
