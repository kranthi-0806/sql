SELECT product_name,price
    from products
    where price>(SELECT avg(price) from products);
SELECT product_name,price
    from products
    where price<(SELECT avg(price) from products);
SELECT first_name,registration_date from customers
    where registration_date>(SELECT min(registration_date) from customers);
SELECT product_name,stock_quantity from products
    where stock_quantity>(SELECT avg(stock_quantity) from products);
SELECT first_name from customers
    where customer_id in(SELECT customer_id from orders);
SELECT first_name from customers
    where customer_id not in(SELECT customer_id from orders);
SELECT product_name from products 
    where product_id not in(SELECT product_id from order_items);
SELECT * from orders
    where customer_id in(SELECT customer_id from customers where city='Hyderabad');
SELECT first_name from customers
    where customer_id in(SELECT customer_id from orders where order_status='Delivered');
SELECT product_name,price from products
where price >(SELECT max(price) from products
where category in('Accessories'));
SELECT customer_id,first_name,city from customers
    where customer_id in(SELECT customer_id from orders where order_status='Delivered');
