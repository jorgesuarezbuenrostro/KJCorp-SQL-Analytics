# Reproduction and compatibility

## Portable SQL review

From the project root, run:

```bash
python scripts/run_demo.py
```

The runner uses Python's standard-library SQLite engine and a new in-memory database. It loads the included SQLite schema and seed, enables foreign-key enforcement and supplies YEAR/MONTH functions for the shared analytical queries. It exports all 19 query outputs and checks known counts, aggregates, constraint enforcement and reconciliation observations.

SQLite does not reproduce every MySQL behavior. In particular, its type affinity, DECIMAL storage, text collation, length handling and ENUM representation differ. The included results are labelled as SQLite compatibility results; they do not prove native MySQL execution or production portability.

## Native MySQL

Use a MySQL 8.0-or-later environment and a fresh demo database. From the project root, replacing `YOUR_USER` with your local database account:

```bash
mysql -u YOUR_USER -p -e "CREATE DATABASE kjcorp_portfolio;"
mysql -u YOUR_USER -p kjcorp_portfolio < sql/mysql/00_schema.sql
mysql -u YOUR_USER -p kjcorp_portfolio < sql/mysql/01_seed.sql
mysql -u YOUR_USER -p kjcorp_portfolio < queries/02_original_queries.sql
mysql -u YOUR_USER -p kjcorp_portfolio < queries/03_portfolio_queries.sql
```

The schema and seed are for a fresh database; rerunning seed insertion into an already populated database is not the review workflow. The original combined course file includes its original reset commands and is preserved as source evidence, not used by the Python runner.

The MySQL statements were parsed in the MySQL dialect during preparation. A MySQL server was not available in the preparation environment, so the native commands above were not executed there.

## Figures

The published figures are included. To regenerate them, install the optional plotting dependency:

```bash
python -m pip install -r requirements-figures.txt
python scripts/build_figures.py
```

Graphviz's `dot` executable is required to regenerate the relational diagram. The plot uses the exported query results; run the SQL review first if those files are missing.

## Measurement

- A sale header, a sale line, an inventory row and a payment are distinct data grains.
- Invoice totals, line subtotals and payment amounts are different measures. The supplied values are preserved.
- The course does not specify currency, so amounts are not labelled as dollars or soles.
- Sales and inventory receive an explicit fixed technical timestamp. It is not historical demand evidence.
- Customer features describe records for subsequent analysis; no K-means model is trained.

## References

- [MySQL foreign-key constraints](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html)
- [MySQL date and time functions](https://dev.mysql.com/doc/refman/8.4/en/date-and-time-functions.html)
- [SQLite foreign-key support](https://www.sqlite.org/foreignkeys.html)
