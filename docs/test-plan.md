# Test Plan — Sakila DVD Rental Database (MySQL 8)

## 1. Objective
Verify that the Sakila database has the correct **structure**, **clean data** and **working rules**
(constraints, triggers, functions), using SQL queries only.

## 2. System under test
| Item | Value |
|------|-------|
| Database | Sakila — the official MySQL sample database for a DVD rental business |
| Engine | MySQL 8.0 (runs in a Docker service container on GitHub Actions) |
| Size | 16 tables, 599 customers, 1,000 films, 16,044 rentals, 16,044 payments |
| Source | https://dev.mysql.com/doc/sakila/en/ (BSD licence, files in `database/` unchanged) |

## 3. Scope

**In scope**
| Area | What we check | Tests |
|------|---------------|------:|
| Schema | tables, primary keys, column types, NOT NULL, foreign keys, unique keys | 6 |
| Row counts | data load is complete; one payment per rental | 2 |
| Data integrity | orphan records, duplicates, cross-table consistency | 6 |
| Business rules | amounts, dates, ratings, email format, required links | 9 |
| Constraints | the database refuses bad inserts and deletes | 6 |
| Triggers & functions | `ins_film`, `upd_film`, `customer_create_date`, `inventory_in_stock`, `get_customer_balance` | 5 |
| **Total** | | **34** |

**Out of scope:** performance and load, user permissions, backup and restore, the application UI.

## 4. Approach
- Every test is one `.sql` file in `tests/`, with a short header (ID, title, type, expected result).
- **Data tests** look for bad rows. No rows returned = PASS.
- **Constraint tests** try to write bad data. MySQL raising an error = PASS.
  They run inside `START TRANSACTION ... ROLLBACK`, so the data never changes.
- A failing test that matches a logged defect is reported as **KNOWN DEFECT**, so the pipeline
  stays green and only **new** failures break the build.

## 5. Environment and execution
- GitHub Actions starts a fresh MySQL 8.0 container on every run, loads the schema and data,
  then runs `./run-tests.sh`.
- Runs on every push, weekly (Monday), and on demand.
- Results: job summary on GitHub, plus `results/report.md` and `results/results.csv` as a downloadable artifact.

## 6. Entry and exit criteria
| Entry | Exit |
|-------|------|
| MySQL is healthy and the sakila schema and data are loaded | all 34 tests executed |
| Connection check passes | 0 new failures; every failure has a defect ID in `docs/defects.md` |

## 7. Defect severity
| Severity | Meaning | Example |
|----------|---------|---------|
| High | wrong money or lost data | payment of 0.00 |
| Medium | wrong result the business relies on | negative customer balance |
| Low | incomplete or confusing data | address without postal code |

## 8. Deliverables
- 34 SQL test cases (`tests/`)
- Test runner (`run-tests.sh`) and CI pipeline (`.github/workflows/database-tests.yml`)
- Defect report (`docs/defects.md`)
- Test summary report (`docs/test-summary-report.md`)
