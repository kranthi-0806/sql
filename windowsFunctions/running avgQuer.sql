SELECT
    product_id,
    product_name,
    price,
    AVG(price) OVER(
        ORDER BY product_id
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_average
FROM products;
SELECT product_id,price,avg(price) over(order by product_id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) from products;