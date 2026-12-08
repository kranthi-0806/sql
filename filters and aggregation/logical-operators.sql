SELECT * from products
where price>2000 and stock_quantity>10;
SELECT * from customers
where city='Hyderabad' or city='Chennai';
SELECT * from products 
where not category='Electronics';
SELECT * from orders
where order_status='Delivered' or order_status='Shipped';
SELECT * from products
where price>5000 and stock_quantity<20;
SELECT * from products
where price<1000 or stock_quantity>100;
SELECT * from products
where price>1000 and category<>'Accessories';
SELECT * from customers
where (not city='Hyderabad') and (not city='Chennai');