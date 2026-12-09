SELECT customers.first_name,orders.order_id
    from customers
    RIGHT JOIN orders
    on customers.customer_id=orders.customer_id;
SELECT customers.city,orders.order_id
from customers
RIGHT JOIN orders
on customers.customer_id=orders.customer_id;

SELECT products.product_name,order_items.order_item_id
from products
RIGHT JOIN order_items
on products.product_id=order_items.product_id;
SELECT products.price,order_items.order_item_id
from products
RIGHT JOIN order_items
on products.product_id=order_items.product_id;