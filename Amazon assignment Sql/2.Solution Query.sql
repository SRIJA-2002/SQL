-- 1. Customers who purchased more than $80 (Total)
SELECT u.name, u.email, -- Select customer name and email
SUM(o.total_amount) AS total_spent -- Add all orders of one customer to find total spent
FROM Users u -- Get data from Users table
JOIN Orders o ON u.user_id = o.user_id -- Connect Users with Orders
GROUP BY u.user_id -- Group all orders by each customer
HAVING SUM(o.total_amount) > 80; -- Filter only customers whose total is above 80


-- 2. Orders in last 280 days with customer details
SELECT o.*, u.name, u.email -- Select all order details + customer name and email
FROM Orders o -- Get data from Orders table
JOIN Users u ON o.user_id = u.user_id -- Connect Orders with Users
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 280 DAY); -- Filter last 280 days only

-- 3. Average price for each category
SELECT category, AVG(price) AS avg_price -- Select category and average price
FROM Products -- Get data from Products table
GROUP BY category; -- Group results by category

-- 4. Customers who purchased Electronics
SELECT u.name -- Select customer name
FROM Users u -- Get data from Users table
JOIN Orders o ON u.user_id = o.user_id -- Connect Users to Orders
JOIN OrderDetails od ON o.order_id = od.order_id -- Connect Orders to OrderDetails
JOIN Products p ON od.product_id = p.product_id -- Connect OrderDetails to Products
WHERE p.category = 'Electronics'; -- Filter only Electronics category

-- 5. Total products sold and revenue per product
SELECT p.product_name, -- Select product name
SUM(od.quantity) AS total_sold, -- Calculate total quantity sold
SUM(od.quantity * p.price) AS total_revenue -- Calculate total revenue
FROM Products p -- Get data from Products table
JOIN OrderDetails od ON p.product_id = od.product_id -- Connect Products to OrderDetails
GROUP BY p.product_name; -- Group results by product name

-- 6. Increase Books price by 10%
UPDATE Products -- Update Products table
SET price = price * 1.10 -- Increase price by 10%
WHERE category = 'Books'; -- Apply only for Books category

-- 7. Delete orders before 2020
DELETE FROM Orders -- Delete from Orders table
WHERE order_date < '2020-01-01'; -- Delete only orders before 2020

-- 8. Order details on 2024-05-01
SELECT u.name AS customer_name, p.product_name, od.quantity -- Select customer, product and quantity
FROM Orders o -- Get data from Orders table
JOIN Users u ON o.user_id = u.user_id -- Connect Orders to Users
JOIN OrderDetails od ON o.order_id = od.order_id -- Connect Orders to OrderDetails
JOIN Products p ON od.product_id = p.product_id -- Connect OrderDetails to Products
WHERE o.order_date = '2024-05-01'; -- Filter only this date

-- 9. Each customer and their total orders
SELECT u.name, COUNT(o.order_id) AS total_orders -- Select customer name and count orders
FROM Users u -- Get data from Users table
LEFT JOIN Orders o ON u.user_id = o.user_id -- Connect Users to Orders, include 0 orders also
GROUP BY u.name; -- Group results by customer name

-- 10. Find the average rating of all products
SELECT AVG(rating) AS average_rating
FROM Products;


-- 11. Customers who purchased more than 1 unit
SELECT u.name, p.name AS product_name, SUM(od.quantity) AS total_quantity -- Select customer, product and total quantity
FROM Users u -- Get data from Users table
JOIN Orders o ON u.user_id = o.user_id -- Connect Users to Orders
JOIN OrderDetails od ON o.order_id = od.order_id -- Connect Orders to OrderDetails
JOIN Products p ON od.product_id = p.product_id -- Connect OrderDetails to Products
GROUP BY u.name, p.name -- Group by customer and product
HAVING SUM(od.quantity) > 1; -- Filter only where total quantity is more than 1


-- 12. Total revenue per category
SELECT p.category, SUM(od.quantity * p.price) AS total_revenue -- Select category and total revenue
FROM Products p -- Get data from Products table
JOIN OrderDetails od ON p.product_id = od.product_id -- Connect Products to OrderDetails
GROUP BY p.category; -- Group results by category