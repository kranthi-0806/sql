SELECT product_name,price,ROW_NUMBER() over(order by price DESC) from products;
SELECT product_name,price,ROW_NUMBER() over(PARTITION BY category order by price DESC) from products;
SELECT order_id,customer_id,order_date,ROW_NUMBER() over( ORDER BY order_date DESC) from orders;
SELECT product_name,category,price,sum(price) over( PARTITION BY category order by price DESC) from products;
