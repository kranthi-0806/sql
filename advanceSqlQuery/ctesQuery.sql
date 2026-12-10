with Hydeabad_cus as (SELECT first_name ,last_name,city from customers where city='Hyderabad')
    SELECT * from Hydeabad_cus;
with average_price AS(SELECT AVG(price) as p from products)
    SELECT product_name,price from products where price>(SELECT p from average_price);
with orders_of_cus as(SELECT customer_id,count(*) as list from orders GROUP BY customer_id)
    SELECT * from orders_of_cus ORDER BY customer_id;
with del_order as (SELECT customer_id from orders where order_status='Delivered')
    SELECT first_name ,city from customers where customer_id in (SELECT * from del_order);
with orders_det as(SELECT orders.customer_id,orders.order_id,order_items.quantity,order_items.unit_price from orders 
    LEFT JOIN order_items
    on orders.order_id=order_items.order_id),
    price_del as( select customer_id,sum(quantity*unit_price) as price from orders_det GROUP BY customer_id)
    SELECT customers.customer_id,customers.first_name,price_del.price as totalspending from customers 
    LEFT JOIN price_del
    on customers.customer_id=price_del.customer_id
    where price>10000;