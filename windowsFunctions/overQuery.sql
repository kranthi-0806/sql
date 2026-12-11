SELECT product_name,price,avg(price) over() as avgprice from products;
SELECT product_name,price,max(price) over() as maxprice from products;
SELECT product_name,price,sum(stock_quantity) over() as stock from products;
SELECT order_id,order_date,count(*) over() as allOrders from orders;