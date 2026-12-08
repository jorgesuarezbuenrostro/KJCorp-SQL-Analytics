# Academic provenance and portfolio preparation

## Original project

The supplied presentation identifies a Group 7 SQL Databases course project at the University of Niagara Falls Canada, dated March 24, 2025, supervised by Dr. Mohannad Al Mousa. Team names follow the presentation's closing acknowledgements: Jose Antonio Ayon, Luis Carlo Negrete, Nulindo Liyanagamage and Jorge Suarez. The title slide abbreviates or spells some names differently.

Jorge confirmed that all team members contributed jointly to all areas of the project. No exclusive individual ownership of the schema, queries or presentation is claimed. He also confirmed that the customer, payment and employee data are simulated course records.

The business context and company name come from the submitted presentation. The simulated records and resulting amounts do not establish the real company's sales, staff compensation, receivables or operational performance.

## Source files

The two supplied SQL files have identical executable database-creation and data-insertion statements after comments and whitespace are removed. The second file adds ten SELECT statements. For a concise source archive, the repository retains that combined second version and the unchanged presentation. Hashes of all three supplied files are recorded in `source_manifest.json`.

The original combined file preserves its original database reset statements. The modular portfolio schema and seed files are intended for a fresh, explicitly selected demo database.

## Portfolio additions

- Separated the MySQL schema, seed data, original queries and refined portfolio queries.
- Added a SQLite compatibility edition and an executable, in-memory review harness. This is not a claim of fresh native MySQL execution.
- Represented MySQL AUTO_INCREMENT and ENUM fields with SQLite's integer primary keys and explicit CHECK constraints. Removed the redundant company upsert from the fresh-demo seed.
- Added explicit sale and inventory timestamps at `2025-03-24 12:00:00`. The original INSERT statements omit those fields and rely on CURRENT_TIMESTAMP. The fixed value is a technical snapshot chosen from the presentation date, not an observed sales timestamp.
- Added customer-ID grouping, payment pre-aggregation, derived payment statuses and header/line reconciliation queries.
- Added result CSVs, constraint checks, a selected-column relational diagram and explanatory figures.

Code cleanup, compatibility conversion, validation, charts and documentation for this portfolio edition used AI assistance. The original course work and the later review additions are identified separately.

## Data and interpretation boundaries

The simulated seed contains 78 customer IDs but repeated display names. Name-level aggregation therefore merges distinct records. It also contains header/line and declared/derived payment-status differences. The review preserves those differences rather than fabricating reconciled values.

The monthly sales extract demonstrates SQL feature preparation. Because the seed does not contain observed sale dates, it is not a usable historical demand series. Payment dates are retained as supplied. The inventory CASE threshold is illustrative, not an optimized stock policy. No clustering, forecasting model, profit estimate or measured operational improvement is claimed.
