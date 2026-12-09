SELECT customers.first_name,orders.order_id
from customers
FULL OUTER JOIN orders
on customers.customer_id=orders.customer_id;
SELECT products.product_name,order_items.order_item_id
from products
full OUTER JOIN order_items
on products.product_id=order_items.product_id;
SELECT customers.first_name,products.product_name
    from customers
    CROSS JOIN products;
SELECT customers.city,products.price
    from customers 
    CROSS JOIN products