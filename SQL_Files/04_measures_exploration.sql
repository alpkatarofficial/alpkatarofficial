/* This part is measurse exploration. I am doing this to explore the key metrics of the business 
   in the dataset. Now it is time to let aggregations come into play. */

--To find the total sales
SELECT CAST(SUM(sales_amount) AS MONEY) AS total_revenue FROM fact_sales;

--To find how many items are sold
SELECT SUM(quantity) AS total_quantity FROM fact_sales;

--To find the average selling price
SELECT CAST(ROUND(AVG(price),2) AS MONEY) AS average_product_price FROM fact_sales;

--To find the total number of Orders
SELECT COUNT(DISTINCT order_number) AS total_orders FROM fact_sales;

--To find the total number of products
SELECT COUNT(product_key) AS total_products FROM dim_products;
  
--To find the total number of customers
SELECT COUNT(customer_key) AS total_customers FROM dim_customers;

--To find the total number of customers that has placed an order
SELECT COUNT(DISTINCT customer_key) AS total_customers_who_placed_orders FROM fact_sales;

/* #Insight: As you see, the number of total customers is equal to number of customer who placed order,
   which means that all people who signed up the company website also purchased at least one thing. 
   Within this context, our Lead Conversion Rate (LTR) is 100%*/

-- To generate a report that shows all key metrics of our business

SELECT 'Total Sales' AS measure_name, SUM(sales_amount) AS measure_value FROM fact_sales
UNION ALL
SELECT 'Total Quantity',              SUM(quantity) FROM fact_sales
UNION ALL
SELECT 'Average Product Price',       ROUND(AVG(price),2) FROM fact_sales
UNION ALL
SELECT 'Total Nr. Orders',            COUNT(DISTINCT order_number) FROM fact_sales
UNION ALL
SELECT 'Total Nr. Products',          COUNT(product_key) FROM dim_products
UNION ALL
SELECT 'Total Nr. Customers',         COUNT(customer_key) FROM dim_customers
UNION ALL
SELECT 'Total Nr. Paying Customers',  COUNT(DISTINCT customer_key) FROM fact_sales




