-- TCL - Transaction Control Language
USE instamart;

START TRANSACTION;
INSERT INTO customers VALUES (7, 'Test', 'Chennai', 'test@gmail.com');
SELECT * FROM customers;
ROLLBACK;
SELECT * FROM customers;