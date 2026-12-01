  /* This part is measurse exploration. I am doing this to explore the key metrics of the 
     business in the dataset. Now it is time to let aggregations come into play. */


--To find the total sales since the beginning
SELECT SUM(amount) AS total_revenue FROM payments;


--To find the total sales for the year 2023:
SELECT 
    SUM(p.amount) AS total_revenue_2023
FROM payments AS p 
LEFT JOIN orders AS o 
ON p.order_id =  o.order_id
WHERE order_date::date > DATE '2022-12-31' AND order_date::date < DATE '2024-01-01';


--To find how many items are sold so far:
SELECT SUM(qty) AS total_quantity FROM order_items;


--To find how many items are sold in 2023:
SELECT
    SUM(oi.qty) AS total_quantity_2023
FROM order_items AS oi 
LEFT JOIN orders AS o 
ON oi.order_id = o.order_id
WHERE order_date::date > DATE '2022-12-31' AND order_date::date < DATE '2024-01-01';


--To find the average product price:
SELECT ROUND(AVG(price),2) AS avg_product_price FROM products;


--To find the total number of orders:
SELECT COUNT(DISTINCT order_id) AS total_orders FROM orders;


--To find the total number of products:
SELECT COUNT(DISTINCT product_id) AS total_products FROM products;

---------------------------------------------------------------------------------------------------------
--To find the total number of customers:
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM customers;


--To find the total number of customers that has placed at least one order:
SELECT COUNT(DISTINCT customer_id) AS total_customers_only_placing_orders FROM orders;

/* #Insight: Using the last 2 queries above, I found out that the number of customer ids in orders table
    is lower than the ones in customers table. That means that not every customer has made an order. In 
    order to find how many, we can use the query below: */

SELECT
(SELECT COUNT(DISTINCT customer_id) FROM customers) - (SELECT COUNT(DISTINCT customer_id) FROM orders) 
AS "# of customers who has not placed an order so far"
---------------------------------------------------------------------------------------------------------

--To find the total number of employees: 
SELECT COUNT(DISTINCT employee_id) AS employee_count FROM employees;


--To find the total number of returns: 
SELECT COUNT(DISTINCT return_id) AS total_returns FROM returns;


--To find the total number of stores: 
SELECT COUNT(DISTINCT store_id) AS total_stores FROM stores;


--To find the total number of suppliers: 
SELECT COUNT(DISTINCT supplier_id) AS total_suppliers FROM suppliers;


--To generate a single report that shows all all of these metrics:
SELECT 'Total Monetary Amount of Sales' AS measure_name, SUM(amount) AS measure_value FROM payments
UNION ALL
SELECT 'Total Number of Items Sold',    SUM(qty) FROM order_items
UNION ALL
SELECT 'Average Product Price' ,       ROUND(AVG(price),2) FROM products
UNION ALL
SELECT 'Total Number of Orders',       COUNT(DISTINCT order_id) FROM orders
UNION ALL
SELECT 'Total Number of Products',     COUNT(DISTINCT product_id)  FROM products
UNION ALL
SELECT 'Total Number of Customers',    COUNT(DISTINCT customer_id) FROM customers
UNION ALL
SELECT 'Total Number of Customers Who Placed At Least One Order', COUNT(DISTINCT customer_id) FROM orders
UNION ALL
SELECT 'Total Number of Employees',    COUNT(DISTINCT employee_id) FROM employees
UNION ALL
SELECT 'Total Number of Returns',      COUNT(DISTINCT return_id) FROM returns
UNION ALL
SELECT 'Total Number of Stores',       COUNT(DISTINCT store_id) FROM stores
UNION ALL
SELECT 'Total Number of Suppliers',    COUNT(DISTINCT supplier_id) FROM suppliers


