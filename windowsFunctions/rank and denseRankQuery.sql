SELECT product_name,price,rank() over(ORDER BY price desc) from products;
SELECT product_name,price,dense_rank() over(ORDER BY price desc) from products;
SELECT product_name,price,rank() over(PARTITION BY category ORDER BY price desc) from products;
SELECT product_name,price,dense_rank() over(PARTITION BY category ORDER BY price desc) from products;
SELECT DISTINCT price,category,DENSE_RANK() over(PARTITION BY category order by price desc) from products;
SELECT  price,category,DENSE_RANK() over(PARTITION BY category order by price desc) from products limit 3;
with  prices as(SELECT  price,category,dense_rank() over(PARTITION BY category ORDER BY price DESC) as rank_price from products)
SELECT   * from prices where rank_price<=3;