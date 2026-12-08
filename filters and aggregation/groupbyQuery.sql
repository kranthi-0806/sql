SELECT city,count(*) from customers
GROUP BY city;
SELECT count(*) from products
GROUP BY category;
SELECT category,avg(price) from products
GROUP BY category;
SELECT category,sum(stock_quantity) from products
GROUP BY category;
SELECT order_status,count(*) from orders GROUP BY order_status;
select category,max(price) from products
GROUP BY category;
select category,min(price) from products
GROUP BY category;

