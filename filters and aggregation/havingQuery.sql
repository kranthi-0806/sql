select category,count(*) as c from products
GROUP BY category
having count(*)>=3;
select category,avg(price) as c from products
GROUP BY category
having avg(price)>=5000;
select category,sum(stock_quantity) as c from products
GROUP BY category
having sum(stock_quantity)>100;
select order_status,count(order_status) from orders
GROUP BY order_status
having count(order_status)>5;
select category,max(price) from products
GROUP by category
HAVING max(price)>10000;
SELECT city,count(city) from customers
GROUP BY city
having count(city)>2

