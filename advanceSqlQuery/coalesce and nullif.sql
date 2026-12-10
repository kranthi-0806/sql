SELECT coalesce(city,'no') as city from customers;
SELECT COALESCE('Hyderabad', NULL, NULL, 'Unknown') as city from customers;
SELECT COALESCE(NULL, NULL, 'Vijayawada', 'Unknown');SELECT NULLIF(50, 50);
SELECT NULLIF(150, 100);
SELECT NULLIF('SQL', 'SQL');