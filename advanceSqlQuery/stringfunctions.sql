SELECT UPPER(first_name) FROM customers;

SELECT LOWER(first_name) FROM customers;

SELECT INITCAP(first_name) FROM customers;
SELECT LENGTH(first_name) FROM customers;

SELECT TRIM('  Ravi  ');

SELECT LTRIM('  Ravi');

SELECT RTRIM('Ravi  ');
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;

SELECT CONCAT_WS('-', '2026', '12', '10');

SELECT first_name || ' ' || last_name AS full_name
FROM customers;
SELECT LEFT(product_name, 3) FROM products;

SELECT RIGHT(product_name, 3) FROM products;

SELECT SUBSTRING(product_name FROM 1 FOR 4)
FROM products;
SELECT REPLACE('Hello World', 'World', 'SQL');

SELECT TRANSLATE('12345', '123', 'ABC');
SELECT POSITION('a' IN first_name)
FROM customers;

SELECT STRPOS(first_name, 'a')
FROM customers;

SELECT STARTS_WITH(first_name, 'R')
FROM customers;SELECT LPAD('123', 5, '0');

SELECT RPAD('123', 5, '0');
SELECT REVERSE(first_name)
FROM customers;

SELECT REPEAT('SQL', 3);

SELECT ASCII('A');

SELECT CHR(65);