SELECT * from customers 
LIMIT 5;
SELECT product_name from products LIMIT 10;
SELECT product_name ,price from products 
order by price asc
LIMIT 5;
SELECT product_name, price from products 
order by price DESC
LIMIT 3;
SELECT * From orders ORDER BY order_date LIMIT 10;
SELECT * from products ORDER by stock_quantity LIMIT 10; 