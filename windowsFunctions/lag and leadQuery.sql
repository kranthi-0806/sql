SELECT order_date,order_id,lag(order_date) over( ORDER BY order_id) as previous_order from orders;
SELECT order_date,order_id,lead(order_date) over( ORDER BY order_id) as next_order from orders;
with dif as(SELECT order_date,order_id,lag(order_date) over(ORDER BY order_date) as pre_order from orders)
SELECT order_date-pre_order as difdays from dif;
SELECT order_date,order_id,lag(order_date) over(PARTITION BY  customer_id ORDER BY order_id) as next_order from orders;
SELECT order_date,order_id,lead(order_date) over(PARTITION BY  customer_id ORDER BY order_id) as next_order from orders;
SELECT order_date,order_id,lead(order_date) over(PARTITION BY  customer_id ORDER BY order_id) as next_order,lag(order_date)over(PARTITION by customer_id ORDER BY order_date) from orders;