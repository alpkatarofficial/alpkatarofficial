/*
===============================================================================
Exploratory Data Analysis (EDA) — PostgreSQL Implementation
===============================================================================
Dataset & Concept: Adapted from Data With Baraa's SQL Analytics project.
Implementation:    All PostgreSQL queries and documentation written independently.
===============================================================================
*/

/* This part is database exploration. I am doing this to get to know the structure 
   of the database and the tables I'll be working with. */


-- To explore all things(tables, views all of it) in the database
SELECT * FROM information_schema.tables;

-- To explore all columns in the database with filtering options
SELECT * FROM information_schema.columns
WHERE TABLE_NAME = 'dim_customers' 
      OR TABLE_NAME = 'dim_products'
      OR TABLE_NAME = 'fact_sales';












