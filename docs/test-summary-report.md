# Test Summary Report — Sakila Database (MySQL 8)

| Item | Value |
|------|-------|
| Run | [GitHub Actions run #1](https://github.com/ZeyadHatem/mysql-database-testing/actions/runs/46898782985) |
| Date | 2 December 2026 |
| Database server | MySQL Community Server 8.0.46 (fresh Docker container) |
| Data | Sakila official release, loaded unchanged |
| Duration | 38 seconds (start server, load data, run 34 tests) |

## Result

| Total | Passed | Known defects | New failures | Pass rate |
|------:|-------:|--------------:|-------------:|----------:|
| 34 | 28 | 6 | 0 | 82% |

The 6 failing tests point to **5 defects** (DEF-01 is found by two tests).

## By category

| Category | Tests | Passed | Failed | Defects |
|----------|------:|-------:|-------:|---------|
| Schema | 6 | 6 | 0 | none |
| Row counts | 2 | 2 | 0 | none |
| Data integrity | 6 | 5 | 1 | DEF-04 |
| Business rules | 9 | 5 | 4 | DEF-01, DEF-02, DEF-03 |
| Constraints | 6 | 6 | 0 | none |
| Triggers & functions | 5 | 4 | 1 | DEF-05 |
| **Total** | **34** | **28** | **6** | **5** |

## Defects

| ID | Defect | Severity | Rows |
|----|--------|----------|-----:|
| DEF-01 | Payments with an amount of 0.00 | High | 24 |
| DEF-02 | Films with no actor | Medium | 3 |
| DEF-03 | Addresses with no postal code / phone | Low | 4 |
| DEF-04 | Duplicate actor name (SUSAN DAVIS) | Low | 2 |
| DEF-05 | Customer with a negative balance | Medium | 1 |

Full details: [defects.md](defects.md)

## What worked well
- **Structure is solid.** All 16 tables, primary keys, foreign keys and NOT NULL rules are in place.
- **The database protects itself.** Every bad insert or delete was refused, each with the expected error code
  (1452, 1048, 1451, 1062).
- **Triggers work.** New and renamed films are copied to the search table; new customers get a create date.

## Observations (not defects)
- 42 films have no copies in any store, so they can never be rented. This may be on purpose (catalogue only).
- 183 rentals have no return date. These are copies still out with customers, which is normal.

## Lessons learned
- A constraint test must check **why** the database refused, not only **that** it refused.
  The first version of TC-CON-01 used customer 99999, which MySQL rejected with error 1264
  (value too big for the column) instead of 1452 (foreign key). The test was green for the wrong reason.
  Since then, every constraint test names the exact error code it expects.
- A rental's date is set by a trigger to `NOW()`. To test the unique key on rentals, both rows had to be
  inserted in one statement so they get the same timestamp.

## Conclusion
The schema and constraints are reliable. The data has 5 quality problems, the most important being
24 payments of 0.00 (DEF-01) and a negative customer balance (DEF-05), both about money.
Recommended next step: fix DEF-01 and DEF-05 first, then add a `CHECK (amount > 0)` constraint so the database
itself refuses zero payments in the future.
