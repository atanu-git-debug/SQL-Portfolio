# SQL Portfolio – Student Database

A collection of SQL scripts demonstrating practical relational database concepts using **MySQL 8.0+**. The scripts use a sample student database with departments, courses and enrollments.

## Topics Covered

- Database and table creation (DDL)
- INSERT, UPDATE and DELETE (DML)
- SELECT, WHERE, DISTINCT, ORDER BY and LIMIT
- Primary keys, foreign keys, UNIQUE and CHECK constraints
- INNER, LEFT, CROSS and SELF JOINs
- Aggregate functions: COUNT, AVG, MIN and MAX
- GROUP BY and HAVING
- Subqueries and Common Table Expressions (CTEs)
- Window functions: RANK and ROW_NUMBER
- CASE expressions
- Views and indexes
- Transactions: COMMIT and ROLLBACK

## Repository Structure

```text
SQL-Portfolio/
├── 01_schema_and_sample_data.sql
├── 02_basic_queries.sql
├── 03_joins.sql
├── 04_aggregate_groupby_having.sql
├── 05_subqueries_cte_window_functions.sql
├── 06_views_indexes.sql
├── 07_transactions.sql
└── README.md
```

## How to Run

1. Install MySQL 8.0 or later and open MySQL Workbench (or another MySQL client).
2. Run `01_schema_and_sample_data.sql` first. It creates the `sql_portfolio` database and inserts sample data.
3. Run the remaining SQL files in numerical order.
4. Review the result grids/output for each query.

The scripts are written for MySQL. Some features, particularly CHECK constraints and window functions, require a modern MySQL 8.0 release.

## Notes

- The data is fictional and created only for practice.
- The basic-query script inserts, updates and deletes a temporary demo student.
- The transaction script demonstrates both ROLLBACK and COMMIT. It inserts a demo course, so running it repeatedly will create a duplicate-name error because `course_name` is unique.
- Review each script before running it against any real database.

## Author

Atanu Maity  
B.Tech – Computer Science and Engineering  
Haldia Institute of Technology
