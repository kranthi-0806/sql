SELECT order_date from orders;
SELECT EXTRACT(year from order_date) from orders;
SELECT EXTRACT(MONTH from order_date) from orders;
SELECT EXTRACT(day from order_date) from orders;
SELECT CURRENT_DATE;
SELECT CURRENT_TIMESTAMP;
SELECT order_id,order_date from orders;
SELECT order_date+INTERVAL '7 days' from orders;
SELECT order_date-INTERVAL '30 days' from orders;
SELECT CURRENT_DATE-order_date from orders;
SELECT order_id,order_date from orders
where EXTRACT(year from order_date)=EXTRACT(year from CURRENT_DATE);