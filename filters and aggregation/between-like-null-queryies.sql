SELECT * from products
where price between 1000 and 5000 ;
SELECT * from customers
where registration_date between '2025-06-01' and '2025-07-30';
SELECT * from customers
where first_name Ilike 'K%';
SELECT * from customers
where first_name Ilike '%K%';
SELECT * from customers
where city is  null;
SELECT * from customers
where city is not null;