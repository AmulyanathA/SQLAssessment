# HCL Training – SQL Assessment 3

- **Student Name:** Amulyanath Ayiluri
- **Student ID:** 2300032359
- **Database Used:** MySQL 8.0

## How to Create the Database and Run the Scripts
1. Open **MySQL Workbench** or the **MySQL CLI** (`mysql -u root -p`).
2. Run `database/01_create_tables.sql` to create the `hcl_sql_assessment3` database and define `Department`, `Employee`, and `Project` with primary keys, foreign keys, and constraints.
3. Run `database/02_insert_sample_data.sql` to insert the sample rows into `Department`, `Employee`, and `Project`.
4. Run the query scripts in order:
    - `queries/03_crud_queries.sql`
    - `queries/04_joins_aggregations.sql`
    - `queries/05_views_indexes_constraints.sql`
    - `queries/06_transactions.sql`
5. Review `ai-validation/07_ai_generated_sql_validation.md` for AI SQL validation and fixes.

## Repository Structure & File Descriptions
- `database/01_create_tables.sql` – Creates `hcl_sql_assessment3` and defines `Department`, `Employee`, and `Project` tables with keys and constraints.
- `database/02_insert_sample_data.sql` – Inserts initial sample records for `Department`, `Employee`, and `Project`.
- `queries/03_crud_queries.sql` – Covers `INSERT`, `UPDATE`, `DELETE`, and `SELECT` filtering (`>`, `IN`, `BETWEEN`, `LIKE`, `IS NULL`).
- `queries/04_joins_aggregations.sql` – Covers `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `FULL OUTER JOIN` equivalent (`LEFT` + `RIGHT` + `UNION`), `GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`.
- `queries/05_views_indexes_constraints.sql` – Creates the `HighSalaryEmployees` view, adds an index on `City`, and demonstrates constraints (`PRIMARY KEY`, `NOT NULL`, `UNIQUE`, `CHECK`, `FOREIGN KEY`) and cascading actions (`ON DELETE CASCADE`, `ON DELETE SET NULL`).
- `queries/06_transactions.sql` – Demonstrates fund transfer transactions with `COMMIT` and `ROLLBACK` along with isolation level checks.
- `ai-validation/07_ai_generated_sql_validation.md` – Documents AI-generated queries, identifies `GROUP BY` and join issues, provides corrected SQL, and includes validation checks.
- `screenshots/table_creation.png` – Screenshot showing table creation and structure.
- `screenshots/query_execution.png` – Screenshot showing CRUD, view, constraint, and transaction execution.
- `screenshots/joins_aggregations.png` – Screenshot showing join and aggregation query outputs.


## Execution Screenshots
### Table Creation & Data Insertion
![Table Creation](screenshots/table_creation.png)

### CRUD Query Execution
![Query Execution](screenshots/query_execution.png)

### Joins & Aggregations
![Joins and Aggregations](screenshots/joins_aggregations.png)
