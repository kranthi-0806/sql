select customers.first_name,orders.order_id
    from customers
    left join orders
    on orders.customer_id=customers.customer_id;
SELECT customers.first_name,orders.order_status from customers
    left join orders
    on orders.customer_id=customers.customer_id;
SELECT products.product_name,order_items.order_item_id
    from products
    LEFT JOIN order_items
    on products.product_id=order_items.product_id;
SELECT orders.order_id,order_items.order_item_id
    from orders
    left join order_items
    on orders.order_id=order_items.order_id;
SELECT customers.first_name,orders.order_id,orders.order_date
    from customers
    LEFT JOIN orders
    on customers.customer_id=orders.customer_id;