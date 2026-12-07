select first_name as customers from customers 
WHERE city='Hyderabad';
select first_name as customers from customers 
WHERE city='Vijayawada';
SELECT product_name from products
WHERE price>5000;
SELECT product_name from products
WHERE price<1000;
SELECT product_name from products
WHERE stock_quantity>=50;
SELECT * from orders
where order_status='Delivered';
SELECT * from orders
where order_status !='Delivered';
SELECT product_name from products
WHERE price=1500;
