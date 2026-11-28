/* This part is ranking analysis. I am doing this to identify and understand the best performers
   as well as the worst ones within specific categories and so on.*/

--To find 5 products generating the highest revenue
SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM fact_sales AS f 
LEFT JOIN dim_products AS p
ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC LIMIT 5;


--To find the 5 worst performing products in terms of sales
SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM fact_sales AS f 
LEFT JOIN dim_products AS p
ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_revenue LIMIT 5;


--To find 5 subcategories generating the highest revenue
SELECT
    p.subcategory,
    SUM(f.sales_amount) AS total_revenue
FROM fact_sales AS f 
LEFT JOIN dim_products AS p
ON f.product_key = p.product_key
GROUP BY p.subcategory
ORDER BY total_revenue DESC LIMIT 5;


--To find 5 products generating the highest revenue
SELECT
    p.product_name,
    SUM(f.sales_amount),
    ROW_NUMBER() OVER(ORDER BY SUM(f.sales_amount) DESC) AS rank_products
FROM fact_sales AS f 
LEFT JOIN dim_products AS p
ON f.product_key = p.product_key
GROUP BY p.product_name LIMIT 5;


--To find the top 10 customers who have generated the highest revenue
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(f.sales_amount) AS total_revenue
FROM fact_sales AS f 
LEFT JOIN dim_customers AS c
ON f.customer_key = c.customer_key
GROUP BY c.customer_id,
         c.first_name,
         c.last_name
ORDER BY total_revenue DESC LIMIT 10;


--To find the 5 customers with the fewest orders placed in Australia
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT f.order_number) AS total_order
FROM fact_sales AS f 
LEFT JOIN dim_customers AS c
ON f.customer_key = c.customer_key
WHERE c.country = 'Australia'
GROUP BY c.customer_id,
         c.first_name,
         c.last_name
ORDER BY total_order LIMIT 3;












