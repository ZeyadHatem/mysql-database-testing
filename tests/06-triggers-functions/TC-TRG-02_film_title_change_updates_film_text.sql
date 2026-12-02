-- ID: TC-TRG-02
-- Title: Renaming a film also renames it in film_text (trigger upd_film)
-- Type: Trigger
-- Expect: no rows

START TRANSACTION;
UPDATE film SET title = 'RENAMED BY QA' WHERE film_id = 1;

SELECT 'trigger upd_film did not update film_text' AS problem
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM film_text WHERE film_id = 1 AND title = 'RENAMED BY QA');
ROLLBACK;
