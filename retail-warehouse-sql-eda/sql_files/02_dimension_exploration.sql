  /* This part is data dimension exploration. I am doing this to understand the granularity of 
     my data and how my data is organized. It will be important in the next parts where aggregations 
     come into play. */


--To explore all categories of our products:
SELECT DISTINCT category_name FROM categories;


--To explore all cities which our business have stores:
SELECT DISTINCT city FROM stores;


--To explore all cities which our customers are coming from:
SELECT DISTINCT city FROM customers;


--To explore all products based on their categories
SELECT DISTINCT category_id, product_id FROM products
  ORDER BY 1, 2;


--To explore all countries which our suppliers are from:
SELECT DISTINCT country FROM suppliers;



