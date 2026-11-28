/* This part is data dimension exploration. I am doing this to understand the granularity of 
   my data and how my data is organized. It will be important in the next parts where aggregations 
   come into play. */


--To explore all countries our customers come from
SELECT DISTINCT(country) FROM dim_customers;

--To explore all categories "The major Divisions"
SELECT DISTINCT category FROM dim_products;

--To explore all products based on their subcategories and categories
SELECT DISTINCT category, subcategory, product_name FROM dim_products
  ORDER BY 1, 2;











