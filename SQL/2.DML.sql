-- DML - Data Manipulation Language
USE instamart;

INSERT INTO customers VALUES
(1, 'Srija', 'Coimbatore', 'srija@gmail.com'),
(2, 'Meena', 'Chennai', 'meena@gmail.com'),
(3, 'Arjun', 'Madurai', 'arjun@gmail.com'),
(4, 'Kriti', 'Coimbatore', 'kriti@gmail.com'),
(5, 'Divya', 'Salem', 'divya@gmail.com'),
(6, 'Priya', 'Trichy', 'priya@gmail.com');

INSERT INTO products VALUES
(101, 'Milk', 30.00, 100),
(102, 'Bread', 25.00, 50),
(103, 'Rice', 60.00, 200);

INSERT INTO orders VALUES
(1001, 1, 101, 2, '2026-11-20'),
(1002, 4, 102, 1, '2026-11-21');

UPDATE products SET price = 32.00 WHERE product_id = 101;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;