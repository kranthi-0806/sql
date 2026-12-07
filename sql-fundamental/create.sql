CREATE TABLE customers(
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50) ,
    registration_date DATE NOT NULL
);
CREATE TABLE products(
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock_quantity INTEGER NOT NULL
);
CREATE TABLE orders(
    order_id	INTEGER	Primary Key,
    customer_id	INTEGER	REFERENCES customers(customer_id),
    order_date	DATE not NULL,
    order_status VARCHAR(30) NOT NULL
);
CREATE TABLE order_items(
order_item_id	INTEGER	Primary Key,
order_id	INTEGER	REFERENCES orders(order_id),
product_id	INTEGER	REFERENCES products(product_id),
quantity	INTEGER	NOT NULL,
unit_price	NUMERIC(10,2)	NOT NULL
);