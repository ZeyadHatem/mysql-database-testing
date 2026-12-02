-- ID: TC-SCH-01
-- Title: All 16 Sakila tables exist
-- Type: Schema
-- Expect: no rows
-- Why: if a table is missing, the application cannot work.

SELECT 'Some tables are missing' AS problem
FROM information_schema.tables
WHERE table_schema = 'sakila' AND table_type = 'BASE TABLE'
HAVING COUNT(*) <> 16;
