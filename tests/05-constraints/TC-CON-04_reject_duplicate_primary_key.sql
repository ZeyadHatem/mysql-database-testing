-- ID: TC-CON-04
-- Title: The database rejects a second film with an existing film_id
-- Type: Constraint (primary key)
-- Expect: error
-- Error: 1062 (duplicate entry)

START TRANSACTION;
INSERT INTO film (film_id, title, language_id) VALUES (1, 'DUPLICATE ID TEST', 1);
ROLLBACK;
