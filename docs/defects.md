# Defect Report

Every defect below was found by a test in this repository and can be reproduced by running the query shown.

| ID | Title | Severity | Found by | Rows |
|----|-------|----------|----------|-----:|
| DEF-01 | Payments recorded with an amount of 0.00 | High | TC-BR-01, TC-BR-04 | 24 |
| DEF-02 | Films with no actor linked | Medium | TC-BR-07 | 3 |
| DEF-03 | Addresses with no postal code or phone number | Low | TC-BR-08 | 4 |
| DEF-04 | Two actors with exactly the same name | Low | TC-INT-05 | 2 |
| DEF-05 | A customer with a negative balance | Medium | TC-FN-02 | 1 |

---

## DEF-01 — Payments recorded with an amount of 0.00
- **Severity:** High (money) · **Priority:** High
- **Expected:** every payment is greater than zero and at least the film's rental rate.
- **Actual:** 24 payments have `amount = 0.00`. All 24 share the exact same timestamp, `2006-02-14 15:16:03`,
  which points to one batch process rather than 24 separate customer payments.
- **Impact:** rentals look paid while no money was collected; revenue reports are understated.
- **Query:**
  ```sql
  SELECT payment_id, customer_id, rental_id, amount, payment_date
  FROM payment
  WHERE amount <= 0;
  ```

## DEF-02 — Films with no actor linked
- **Severity:** Medium · **Priority:** Low
- **Expected:** every film has at least one row in `film_actor`.
- **Actual:** 3 films have none: DRUMLINE CYCLONE (257), FLIGHT LIES (323), SLACKER LIAISONS (803).
- **Impact:** the film page shows an empty cast; searching by actor never finds these films.
- **Query:**
  ```sql
  SELECT f.film_id, f.title
  FROM film f
  LEFT JOIN film_actor fa ON fa.film_id = f.film_id
  WHERE fa.actor_id IS NULL;
  ```

## DEF-03 — Addresses with no postal code or phone number
- **Severity:** Low · **Priority:** Low
- **Expected:** every address has a postal code and a phone number.
- **Actual:** addresses 1 to 4 (used by the stores and staff) have no postal code, and 2 of them have no phone.
- **Impact:** the stores cannot be reached by phone from the address record; mail may not be delivered.
- **Query:**
  ```sql
  SELECT address_id, address, postal_code, phone
  FROM address
  WHERE postal_code IS NULL OR postal_code = '' OR phone IS NULL OR phone = '';
  ```

## DEF-04 — Two actors with exactly the same name
- **Severity:** Low · **Priority:** Low (needs confirmation)
- **Expected:** one actor record per person.
- **Actual:** actor 101 and actor 110 are both "SUSAN DAVIS".
- **Impact:** if this is one person, their films are split across two records. If they are two people,
  the UI needs a way to tell them apart.
- **Query:**
  ```sql
  SELECT first_name, last_name, COUNT(*) AS actors
  FROM actor
  GROUP BY first_name, last_name
  HAVING COUNT(*) > 1;
  ```

## DEF-05 — A customer with a negative balance
- **Severity:** Medium (money) · **Priority:** Medium
- **Expected:** `get_customer_balance()` never returns a negative value (a customer cannot owe less than nothing).
- **Actual:** customer 554 has a balance of **-3.00**: they paid more than their rentals and late fees.
- **Impact:** an overpayment that is neither refunded nor shown to the customer.
- **Query:**
  ```sql
  SELECT customer_id, get_customer_balance(customer_id, NOW()) AS balance
  FROM customer
  WHERE get_customer_balance(customer_id, NOW()) < 0;
  ```
