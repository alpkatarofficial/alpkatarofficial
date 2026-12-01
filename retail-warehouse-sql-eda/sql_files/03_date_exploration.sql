  /* This part is date exploration. I am doing this to explore and understand the boundaries of 
     the dates I have in my tables. */


--To find the date of the first and last orders
SELECT
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order
FROM orders;


--To figure out how many years, quarters, months and weeks of sales data in the tables:
-->Used CAST function to convert date into integer as dates cannot be divided by integers
SELECT
    CAST((MAX(order_date::date) - MIN(order_date::date)) AS INT)/365 AS years_of_sales,
    CAST((MAX(order_date::date) - MIN(order_date::date)) AS INT)/91 AS quarters_of_sales,
    CAST((MAX(order_date::date) - MIN(order_date::date)) AS INT)/30 AS months_of_sales,
    CAST((MAX(order_date::date) - MIN(order_date::date)) AS INT)/7 AS weeks_of_sales
FROM orders;


--To find our first and the most recent customers:
SELECT
    MIN(signup_date) AS first_customer,
    MAX(signup_date) AS last_customer
FROM customers;









