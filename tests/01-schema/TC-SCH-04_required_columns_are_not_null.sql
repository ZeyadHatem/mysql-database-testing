-- ID: TC-SCH-04
-- Title: Required columns do not accept NULL
-- Type: Schema
-- Expect: no rows
-- Why: a customer without a name, or a payment without an amount, must be impossible.

SELECT table_name, column_name
FROM information_schema.columns
WHERE table_schema = 'sakila'
  AND is_nullable = 'YES'
  AND (table_name, column_name) IN (
        ('customer', 'first_name'),
        ('customer', 'last_name'),
        ('customer', 'store_id'),
        ('payment', 'amount'),
        ('payment', 'customer_id'),
        ('rental', 'rental_date'),
        ('rental', 'inventory_id'),
        ('film', 'title')
      );
