/* This part is date exploration. I am doing this to explore and understand the boundaries of 
   the dates I have in my tables. */

--To find the date of the first and last orders
SELECT 
  MIN(order_date) AS first_order,
  MAX(order_date) AS last_order
FROM fact_sales;

--To figure out how many months of sales data in the tables
ALTER TABLE fact_sales ALTER COLUMN order_date TYPE DATE USING order_date::date;

SELECT 
  (MAX(order_date)- MIN(order_date))/30 AS order_range_month
FROM fact_sales;

--To find the youngest and oldest customer
ALTER TABLE dim_customers ALTER COLUMN birthdate TYPE DATE USING birthdate::date;

SELECT
  MIN(birthdate) AS oldest_birthdate,
  (NOW()::date - MIN(birthdate))/365 AS oldest_customer_age,
  MAX(birthdate) AS youngest_birthdate,
  (NOW()::date - MAX(birthdate))/365 AS youngest_customer_age
FROM dim_customers;













