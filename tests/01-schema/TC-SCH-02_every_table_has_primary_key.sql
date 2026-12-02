-- ID: TC-SCH-02
-- Title: Every table has a primary key
-- Type: Schema
-- Expect: no rows
-- Why: without a primary key, rows cannot be identified and duplicates can appear.

SELECT t.table_name AS table_without_primary_key
FROM information_schema.tables t
LEFT JOIN information_schema.table_constraints c
       ON c.table_schema = t.table_schema
      AND c.table_name = t.table_name
      AND c.constraint_type = 'PRIMARY KEY'
WHERE t.table_schema = 'sakila'
  AND t.table_type = 'BASE TABLE'
  AND c.constraint_name IS NULL;
