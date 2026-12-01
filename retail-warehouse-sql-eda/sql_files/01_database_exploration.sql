  /* This part is database exploration. I am doing this to get to know the structure 
     of the database and the tables I'll be working with. */


--To explore all things(tables, views all of it) in the database:
SELECT * FROM information_schema.tables;


--To list all tables I uploaded for future analyses:
SELECT * FROM information_schema.tables
  WHERE table_schema = 'public';


--To explore all columns in the database with table filtering options:
SELECT * FROM information_schema.columns
WHERE TABLE_NAME = 'shipments' OR TABLE_NAME = 'returns'