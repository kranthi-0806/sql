SELECT product_name from products p
where stock_quantity>(SELECT avg(stock_quantity) from products where category=p.category);
SELECT product_name from products p
where price>(SELECT avg(price) from products where category=p.category);
SELECT product_name,category,price from products p
where price<(SELECT avg(price) from products where category=p.category);
SELECT first_name,city from customers c
where (SELECT count(*) from orders o where o.customer_id=c.customer_id)
>(SELECT avg(order_count)
from(select count(*) as order_count from orders GROUP BY customer_id) as grop);
SELECT first_name from customers C
where (select COUNT(*) from orders o where o.customer_id=C.customer_id)>(SELECT COUNT(*) from orders  where customer_id=1);
SELECT max(price) as second from products
where price<(SELECT max(price) from products);