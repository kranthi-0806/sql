select city from customers
UNION ALL
SELECT category from products;
select city from customers
UNION 
SELECT category from products;
select customer_id from customers
INTERSECT
SELECT customer_id from orders
ORDER by customer_id;
select customer_id from customers
EXCEPT
SELECT customer_id from orders;