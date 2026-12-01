# Retail Data Warehouse Exploratory Data Analysis (PostgreSQL)

A multi-part exploratory data analysis (EDA) project built in PostgreSQL on a 12-table relational retail warehouse dataset. The project investigates database structure, date boundaries, core business KPIs, and multi-dimensional performance across customers, products, suppliers, and store payroll—with a dedicated focus on **table grain, join cardinality, and data-integrity checks**.

## Project Structure

```
retail-warehouse-sql-eda/
├── sql_files/
│   ├── 01_database_exploration.sql
│   ├── 02_dimension_exploration.sql
│   ├── 03_date_exploration.sql
│   ├── 04_measures_exploration.sql
│   └── 05_performance_analysis.sql
└── README.md
```

## Dataset Overview

The dataset models an enterprise retail warehouse across **12 relational tables** connected via primary and foreign keys:

* **Core Entities:** `customers`, `stores`, `employees`, `categories`, `suppliers`, `products`, `promotions`
* **Transactions & Logistics:** `orders`, `order_items`, `payments`, `shipments`, `returns`

## Analytical Workflow

1. **Database Exploration (`01_database_exploration.sql`)**  
   Inspects `information_schema.tables` and `information_schema.columns` to map available tables, schemas, and column structures.

2. **Dimension Exploration (`02_dimension_exploration.sql`)**  
   Profiles distinct product categories, store and customer geographies, product-to-category mappings, and supplier countries.

3. **Date Exploration (`03_date_exploration.sql`)**  
   Establishes temporal boundaries (`MIN`/`MAX`) for customer signups and order history, calculating overall span across years, quarters, months, and weeks.

4. **Measures Exploration (`04_measures_exploration.sql`)**  
   Computes baseline KPIs (total revenue, 2023 sales, units sold, average product price, active vs. non-ordering customers, headcount, stores, suppliers, and returns) and consolidates them into a single `UNION ALL` executive summary report.

5. **Performance & Magnitude Analysis (`05_performance_analysis.sql`)**  
   Evaluates distributions, rankings (`DENSE_RANK`), top/bottom performers, category revenue, supplier catalog breadth, and store-level payroll efficiency using CTEs, safe division (`NULLIF`), and explicit decimal casting (`::numeric`).

## Key Data Quality & Cardinality Findings

During exploratory analysis, several schema-level grain mismatches were identified, verified with standalone sanity-check queries, and documented in `05_performance_analysis.sql`:

1. **Payment-to-Line-Item Join Fan-Out (`~3B` vs. `~6.44B`):**  
   `payments` is recorded at the order grain (1 row per order), whereas `order_items` is recorded at the line-item grain (`~60k` rows across `~30k` distinct orders, averaging `~2` items per order). Joining them directly duplicates `payments.amount` on multi-item orders and inflates total revenue from `~3B` to `~6.44B`.

2. **Unmatched Paid Orders (`40,767` Orders / `~410M` with `NULL` Category):**  
   `40,767` distinct `order_id` values appear in `orders` and `payments` (`~410M` total) with zero matching rows in `order_items` across multiple shipment statuses and dates. Using `LEFT JOIN` preserves these orders under a `NULL` category rather than silently dropping `~410M` in revenue via `INNER JOIN`.

3. **Many-to-Many Trap on `store_id` (`orders` $\leftrightarrow$ `employees`):**  
   Joining `orders` directly to `employees` on `store_id` before aggregating multiplies every order by the store's employee count (inflating headcount from `~1,000` to `~72k`). Pre-aggregating revenue and payroll separately in two CTEs at the `store_id` grain ensures an accurate 1-to-1 store-level join for payroll efficiency (`revenue_per_salary_dollar`).

## How to Reproduce

1. Download the 12-table retail warehouse CSV dataset from Kaggle: [Retail Data Warehouse (12-Table, 1M Rows Dataset)](https://www.kaggle.com/datasets/datarspectrum/retail-data-warehouse-12-table-1m-rows-dataset?select=products.csv).
2. Create a PostgreSQL database and import the 12 CSV files into their corresponding tables (`customers`, `stores`, `employees`, `categories`, `suppliers`, `products`, `promotions`, `orders`, `order_items`, `payments`, `shipments`, and `returns`).
3. Execute the scripts inside `sql/` sequentially from `01_database_exploration.sql` through `05_performance_analysis.sql`.