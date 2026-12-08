SELECT * from customers
where city in ('Hyderabad','Chennai','Vijayawada');
SELECT * from customers
where city not in ('Hyderabad','Chennai','Vijayawada');
SELECT * FROM products
where category in ('Electronics', 'Accessories' , 'Furniture');
SELECT * FROM products
where price in (600, 1200 , 1500);
SELECT * from orders
where order_status in('Delivered', 'Shipped','Pending');
SELECT * FROM products
where stock_quantity in (10, 20 , 50,100);
SELECT * FROM products
where category not in ('Electronics', 'Accessories');


