SELECT product_name,category,price,avg(price) over(PARTITION BY category) as avgOfCategory from products;
SELECT product_name,category,price,max(price) over(PARTITION BY category) as maxOfCategory from products;
SELECT product_name,category,price,sum(stock_quantity) over(PARTITION BY category) as stockOfCategory from products;
SELECT order_id,customer_id,count(customer_id) over(PARTITION BY customer_id) as toatlOrders from orders;
SELECT order_id,customer_id,count(customer_id) over(PARTITION BY customer_id) as toatlOrders  from orders WHERE order_status='Delivered';
