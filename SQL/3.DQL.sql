-- DQL - Data Query Language
USE instamart;

SELECT * FROM customers;
SELECT * FROM customers WHERE city = 'Coimbatore';
SELECT * FROM products ORDER BY price DESC;

SELECT o.order_id, c.name, p.product_name, o.quantity
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;