# Task 3 – SQL for Data Analysis (MySQL)

## Dataset Tables
Using the provided CSVs:
- `customer_dim` (customer details; key: `coustomer_key`)
- `item_dim` (product details; key: `item_key`)
- `store_dim` (store location; key: `store_key`)
- `time_dim` (date/time dimension; key: `time_key`)
- `fact_table` (sales facts; keys: `payment_key`, `coustomer_key`, `time_key`, `item_key`, `store_key`; measures: `quantity`, `unit_price`, `total_price`)
- `Trans_dim` (transaction summary)

## What `task3_mysql.sql` Does
1. Drops and recreates all six tables with inferred column types.
2. Loads data from CSV files located in a `dataset/` subfolder using `LOAD DATA LOCAL INFILE`.
3. Runs analysis queries:
   - Total revenue by store (sum of `total_price` grouped by `store_key`)
   - Top 10 customers by spending (`coustomer_key`)
   - Revenue by month and year (join `fact_table` and `time_dim`)
   - Items with above-average average revenue (`item_key`)
4. Creates a view `customer_revenue` that shows total revenue with customer names.
5. Adds indexes on the main key columns for faster querying.

## How to Run
1. Make a folder (e.g. `task3_sql/`).
2. Inside it create folder `dataset/` and copy:
   - customer_dim.csv
   - item_dim.csv
   - store_dim.csv
   - time_dim.csv
   - fact_table.csv
   - Trans_dim.csv
3. Place `task3_mysql.sql` into `task3_sql/`.
4. From terminal (Linux/macOS/WSL):
   `mysql --local-infile=1 -u <user> -p <database> < task3_mysql.sql`
5. Open MySQL Workbench (or any GUI), connect to `<database>`, and run again the SELECT queries from the bottom of `task3_mysql.sql` to view the results.
6. Take screenshots of each result grid:
   - Total revenue by store
   - Top 10 customers
   - Revenue by month/year
   - Items with above-average avg sales
   - `SELECT * FROM customer_revenue LIMIT 20;`
7. Save screenshots in a folder named `screenshots/` in your project and push everything to GitHub.
