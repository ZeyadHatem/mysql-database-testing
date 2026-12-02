-- ID: TC-SCH-03
-- Title: payment.amount is DECIMAL(5,2), not a floating point type
-- Type: Schema
-- Expect: no rows
-- Why: money stored as FLOAT loses cents because of rounding.

SELECT column_name, column_type
FROM information_schema.columns
WHERE table_schema = 'sakila'
  AND table_name = 'payment'
  AND column_name = 'amount'
  AND column_type <> 'decimal(5,2)';
