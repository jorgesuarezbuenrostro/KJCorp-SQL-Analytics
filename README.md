# KJCorp: SQL Database Design & Business Analytics

**MySQL · Relational modelling · Joins and aggregations · Sales, inventory and payments**

How can a distributor connect its operational records and turn them into reliable business insights?

This team course project designs a relational database for the KJCorp business case and uses SQL to explore products, customers, sales, inventory and payments. All seed records are **simulated for the course**, as confirmed by the portfolio owner. The outputs illustrate an academic case, rather than KJCorp's actual business performance.

**10 tables · 78 customers · 25 products · 138 sales · 345 sale lines**

## Relational design

![KJCorp relational model](assets/relational_model.png)

The model connects company, supplier, category, product, inventory, customer, sale, sale-detail, payment and employee records. It uses primary keys, foreign keys, unique values, required fields and explicit referential actions. The diagram shows selected columns; the complete definitions are in the [MySQL schema](sql/mysql/00_schema.sql).

## Business questions and SQL evidence

| Question | SQL approach | Review the work |
| --- | --- | --- |
| Which customers contribute recorded invoice value? | Joins, counts and sums, grouped by customer ID | [Customer summary](results/portfolio/customer_invoice_summary.csv) |
| Which products and categories lead unit sales? | Product/category joins and quantity aggregation | [Product demand](results/portfolio/product_demand.csv) · [Category demand](results/portfolio/category_demand.csv) |
| Which stock records merit review? | Inventory joins and an illustrative threshold using CASE | [Inventory snapshot](results/portfolio/inventory_snapshot.csv) |
| How do payments compare with recorded invoice amounts? | Pre-aggregation, a CTE, LEFT JOIN, COALESCE and derived status | [Payment reconciliation](results/portfolio/payment_reconciliation.csv) |
| Can the records support further analysis? | Customer frequency/value features and monthly quantity extracts | [Customer features](results/portfolio/customer_features.csv) · [Monthly extract](results/portfolio/monthly_demand_features.csv) |

The [10 original SELECT queries](queries/02_original_queries.sql) preserve the course analysis. The [nine portfolio queries](queries/03_portfolio_queries.sql) add explicit IDs, clearer measurement and reconciliation. These review additions are distinguished from the original submission in the [provenance notes](docs/provenance.md).

## What the review makes visible

![Unit demand and recorded value measures](assets/sql_business_overview.png)

- **Customer identity matters:** the original grouping by customer name produces 63 groups. Grouping by customer ID preserves all 78 customers with sales; repeated names refer to different records.
- **Header and line values require reconciliation:** 126 of 138 sales have a difference between the invoice header total and the sum of sale-line subtotals. The line arithmetic itself is consistent.
- **Payment status benefits from an explicit calculation:** 25 manually recorded statuses differ from the status derived from payments and the invoice header amount.

Those observations belong to the simulated dataset. The portfolio reports the differences and preserves the input values. Currency is not specified in the course materials, so monetary outputs are labelled as recorded amounts without assigning a currency.

## SQL skills demonstrated

The course work covers database and table creation, data insertion, primary/foreign keys, unique and NOT NULL constraints, joins, GROUP BY, ORDER BY, SUM, COUNT, AVG, MAX, YEAR and MONTH. The review edition adds ID-based aggregation and explicit payment/data-quality checks.

The customer and demand queries prepare feature tables for later segmentation or forecasting. No clustering or forecasting model is fitted here. The original seed omits sale timestamps; the portable edition uses an explicitly documented technical snapshot rather than presenting generated dates as historical demand.

## Run the portable review

Python 3.10 or later is sufficient for the SQL execution and CSV exports:

```bash
python scripts/run_demo.py
```

This executes a **SQLite compatibility edition**, enables and checks foreign keys, runs the 10 original and nine portfolio queries, and writes result tables and a [validation summary](results/validation_summary.json). It uses an isolated in-memory database.

The [native MySQL files](sql/mysql/00_schema.sql) are also included. See [setup and compatibility](docs/reproduction.md) for native MySQL commands, dialect differences and validation boundaries. Native MySQL server execution was not performed during this portfolio preparation.

## Team and academic origin

**Group 7 · University of Niagara Falls Canada · SQL Databases course project · March 24, 2025**

**Jose Antonio Ayon · Luis Carlo Negrete · Jorge Suarez · Nulindo Liyanagamage**

The team jointly contributed to the database design, data loading, analytical queries and presentation, as confirmed by Jorge. **Professor: Dr. Mohannad Al Mousa.**

[Original presentation](reports/KJCorp_SQL_Project.pdf) · [Original combined SQL](source/original_course_project.mysql.sql) · [Provenance and review changes](docs/provenance.md) · [LinkedIn](https://www.linkedin.com/in/jorgesuarez-data-analytics-scientist/)
