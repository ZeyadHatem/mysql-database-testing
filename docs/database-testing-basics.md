# Database Testing Basics — the SQL behind every test

Each test in this project uses one of a few simple SQL patterns. This page explains them.

## The rule of every test: "find the bad rows"

A test is a `SELECT` that looks for data that **should not exist**.

- It returns **no rows** → nothing wrong was found → **PASS**
- It returns **rows** → those rows are the bugs → **FAIL** (or a known defect)

```sql
-- "Every payment amount is greater than zero"
SELECT payment_id, amount
FROM payment
WHERE amount <= 0;      -- ask for the BAD rows
```

## 1. Schema tests — is the structure right?

MySQL describes its own tables in `information_schema`. We query it like any other table.

| Question | Table to ask |
|----------|--------------|
| Which tables exist? | `information_schema.tables` |
| What type is a column? Can it be NULL? | `information_schema.columns` |
| Which primary / unique keys exist? | `information_schema.table_constraints`, `statistics` |
| Which foreign keys exist? | `information_schema.referential_constraints` |

## 2. Orphan records — `LEFT JOIN ... IS NULL`

An orphan is a child row whose parent does not exist (a payment for a customer who does not exist).

```sql
SELECT p.payment_id
FROM payment p
LEFT JOIN customer c ON c.customer_id = p.customer_id
WHERE c.customer_id IS NULL;   -- no matching customer = orphan
```

`LEFT JOIN` keeps every payment, and fills the customer columns with NULL when no customer matches.

## 3. Duplicates — `GROUP BY ... HAVING COUNT(*) > 1`

```sql
SELECT email, COUNT(*)
FROM customer
GROUP BY email
HAVING COUNT(*) > 1;     -- any email used more than once
```

`WHERE` filters rows before grouping; `HAVING` filters the groups after counting.

## 4. Business rules — `WHERE` with the opposite of the rule

| Rule | Query looks for |
|------|-----------------|
| Return date is after rental date | `WHERE return_date < rental_date` |
| Rating is one of the allowed values | `WHERE rating NOT IN ('G','PG','PG-13','R','NC-17')` |
| Email looks valid | `WHERE email NOT LIKE '%_@_%._%'` |

## 5. Cross-table consistency — `JOIN` and compare

```sql
-- The person who paid is the person who rented
SELECT p.payment_id
FROM payment p
JOIN rental r ON r.rental_id = p.rental_id
WHERE p.customer_id <> r.customer_id;
```

## 6. Constraint tests — the database must say NO

Here we **try to insert bad data on purpose**. The test passes only if MySQL refuses.
Everything runs inside a transaction that is rolled back, so the data never changes.

The test also checks the **error code**. Any error is not enough: the database must refuse for the right reason.
While building this project, a first version of the foreign key test used customer 99999. MySQL refused it,
but with error 1264 (number too big for the column), not 1452 (foreign key). The test looked green for the
wrong reason. Checking the code caught it.

```sql
START TRANSACTION;
INSERT INTO payment (customer_id, staff_id, amount, payment_date)
VALUES (60000, 1, 5.00, NOW());   -- customer 60000 does not exist -> ERROR 1452 (foreign key)
ROLLBACK;
```

| Constraint | What it protects |
|------------|------------------|
| PRIMARY KEY | no two rows with the same id |
| FOREIGN KEY | no orphans |
| UNIQUE | no duplicate business records |
| NOT NULL | no missing required values |
| ON DELETE RESTRICT | cannot delete a parent that still has children |

| Error code | Meaning |
|-----------:|---------|
| 1048 | column cannot be NULL |
| 1062 | duplicate entry for a primary or unique key |
| 1451 | cannot delete a parent row: a foreign key still points to it |
| 1452 | cannot add a child row: the parent does not exist |

## 7. Triggers and functions

- A **trigger** runs automatically on INSERT / UPDATE / DELETE. We insert a row and check the trigger's effect.
- A **function** returns a value. We call it and check the result is sensible.

```sql
START TRANSACTION;
INSERT INTO film (title, language_id) VALUES ('NILE QA TEST FILM', 1);
SELECT 'trigger did not run' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM film_text WHERE title = 'NILE QA TEST FILM');
ROLLBACK;
```
