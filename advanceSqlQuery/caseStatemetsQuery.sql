SELECT product_name,price ,
    CASE
        when price >20000 then 'premium'
        when price >5000 then 'standard'
        else 'budget'
        end as category
    from products;
with orders_det as(SELECT orders.customer_id,orders.order_id,order_items.quantity,order_items.unit_price from orders 
    LEFT JOIN order_items
    on orders.order_id=order_items.order_id),
    price_del as( select customer_id,sum(quantity*unit_price) as price from orders_det GROUP BY customer_id),
    cus_del as(SELECT customers.customer_id,customers.first_name,price_del.price as totalspending from customers 
    LEFT JOIN price_del
    on customers.customer_id=price_del.customer_id)
    SELECT * ,
    case when totalspending>50000 then 'vip'
    when totalspending>20000 then 'regular'
    else 'basic'
    end as cus_category
    from cus_del;
SELECT order_id,order_status,
    case when order_status='Delivered' then 'completed'
    when order_status='Cancelled' then 'unsuccessful'
    ELSE 'inprogress'
    end as status_category
    from orders;
with price_cat as( select case when price>20000 then 'premium'
    when price>5000 then 'standard'
    ELSE 'budget'
    end as price_category
    from products)
    SELECT price_category,count(*) from price_cat GROUP BY price_category;