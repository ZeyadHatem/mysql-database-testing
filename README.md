# MySQL Database Testing — Sakila DVD Rental

[![Database tests](https://github.com/ZeyadHatem/mysql-database-testing/actions/workflows/database-tests.yml/badge.svg)](https://github.com/ZeyadHatem/mysql-database-testing/actions/workflows/database-tests.yml)
![MySQL 8.0](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/tests-SQL%20only-orange)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)

Database testing of **Sakila**, the official MySQL sample database of a DVD rental business,
with **34 SQL test cases**. Every run starts a fresh MySQL 8 server on GitHub Actions, loads the database and runs all the tests.

**Result:** 28 passed · 6 failed on **5 real data defects**, all documented and reproducible.

## Walkthrough video

https://github.com/user-attachments/assets/9779f2df-1ccf-4661-a33d-1408b6a301fc

*Click the image to watch how the project works: the database, the test approach, constraint tests, the CI run and the defects found.*

---

## What is tested

| # | Category | What it checks | Tests | Result |
|---|----------|----------------|------:|--------|
| 1 | **Schema** | tables exist, primary keys, column types, NOT NULL, foreign keys, unique keys | 6 | ✅ 6 pass |
| 2 | **Row counts** | the data loaded completely; one payment per rental | 2 | ✅ 2 pass |
| 3 | **Data integrity** | orphan records, duplicates, data that disagrees between tables | 6 | ✅ 5 pass · 🐞 1 defect |
| 4 | **Business rules** | positive amounts, valid dates, allowed ratings, email format, required links | 9 | ✅ 5 pass · 🐞 4 defects |
| 5 | **Constraints** | the database **refuses** bad data with the right error code | 6 | ✅ 6 pass |
| 6 | **Triggers & functions** | automatic actions on insert/update, stored functions return sensible values | 5 | ✅ 4 pass · 🐞 1 defect |
| | **Total** | | **34** | **28 pass · 6 known defects** |

## Defects found

| ID | Defect | Severity |
|----|--------|----------|
| DEF-01 | 24 payments recorded with an amount of **0.00**, all at the same second (a batch problem) | High |
| DEF-02 | 3 films have no actor linked | Medium |
| DEF-03 | 4 store/staff addresses have no postal code (2 also no phone) | Low |
| DEF-04 | Two actor records with the same name, SUSAN DAVIS (101 and 110) | Low |
| DEF-05 | Customer 554 has a **negative balance** of -3.00 | Medium |

Details, impact and the query to reproduce each one: [docs/defects.md](docs/defects.md)

---

## How a test works

Each test is one small `.sql` file. The header says what the test expects:

```sql
-- ID: TC-BR-01
-- Title: Every payment amount is greater than zero
-- Type: Business rule (validity)
-- Expect: no rows
-- Defect: DEF-01

SELECT payment_id, customer_id, rental_id, amount
FROM payment
WHERE amount <= 0;
```

| Header | Meaning |
|--------|---------|
| `Expect: no rows` | the query looks for **bad data**: no rows returned = **PASS** |
| `Expect: error` + `Error: 1452` | the test tries to write bad data: MySQL must **refuse it with that exact error code** = **PASS** |
| `Defect: DEF-01` | a failure here is a known, logged defect (**KNOWN DEFECT**), not a new problem |

Tests that write data run inside `START TRANSACTION ... ROLLBACK`, so the database never changes.
Only **new** failures (no defect ID) break the build.

The SQL patterns used (LEFT JOIN for orphans, GROUP BY / HAVING for duplicates, information_schema for structure, and so on)
are explained one by one in [docs/database-testing-basics.md](docs/database-testing-basics.md).

---

## Project structure

```
mysql-database-testing/
├── database/                       Sakila schema + data (official, unchanged)
├── tests/
│   ├── 01-schema/                  6 tests
│   ├── 02-row-counts/              2 tests
│   ├── 03-integrity/               6 tests
│   ├── 04-business-rules/          9 tests
│   ├── 05-constraints/             6 tests
│   └── 06-triggers-functions/      5 tests
├── run-tests.sh                    runs every test, prints the results, writes results/report.md + .csv
├── docs/
│   ├── test-plan.md
│   ├── database-testing-basics.md
│   ├── defects.md
│   └── test-summary-report.md
└── .github/workflows/database-tests.yml
```

## Run it

**On GitHub:** Actions → *Database tests* → *Run workflow*. The results table appears on the run page,
and `results/` can be downloaded as an artifact.

**On your machine** (MySQL 8 installed):

```bash
mysql -u root -p < database/sakila-schema.sql
mysql -u root -p < database/sakila-data.sql
DB_USER=root DB_PASSWORD=yourpassword ./run-tests.sh
```

## Documents

- [Walkthrough video (4:36)](https://github.com/user-attachments/assets/9779f2df-1ccf-4661-a33d-1408b6a301fc)
- [Test plan](docs/test-plan.md): scope, approach, entry/exit criteria
- [Defect report](docs/defects.md): 5 defects with impact and reproduction queries
- [Test summary report](docs/test-summary-report.md): results of the CI run
- [Database testing basics](docs/database-testing-basics.md): the SQL behind every test

---

Part of my QA portfolio: [github.com/ZeyadHatem/QA-Portfolio](https://github.com/ZeyadHatem/QA-Portfolio)
