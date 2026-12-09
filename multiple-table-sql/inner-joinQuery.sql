SELECT customers.first_name,
    orders.order_id
    from customers
    INNER JOIN orders
    on customers.customer_id=orders.customer_id
    ORDER BY customers.customer_id;
SELECT customers.first_name,
    customers.city,orders.order_id
    from customers
    INNER JOIN orders
    on orders.customer_id=customers.customer_id;
SELECT customers.first_name,
    orders.order_date,orders.order_id
    from customers
    INNER JOIN orders
    on orders.customer_id=customers.customer_id;
SELECT products.product_name,orders.order_id
    from order_items
    INNER JOIN  products
    on products.product_id=order_items.product_id
    INNER JOIN orders
    on order_items.order_id=orders.order_id;
SELECT products.product_name,orders.order_id,order_items.quantity
    from order_items
    inner join products
    on products.product_id=order_items.product_id
    inner join orders
    on orders.order_id=order_items.order_id;
SELECT customers.first_name,orders.order_id,products.product_name from order_items
inner join orders
on orders.order_id=order_items.order_id
INNER JOIN products
on products.product_id=order_items.product_id
INNER JOIN customers
on orders.customer_id=customers.customer_id