-- DCL - Data Control Language
USE instamart;

CREATE USER IF NOT EXISTS 'staff'@'localhost' IDENTIFIED BY 'password123';
GRANT SELECT ON instamart.* TO 'staff'@'localhost';
SHOW GRANTS FOR 'staff'@'localhost';
REVOKE SELECT ON instamart.* FROM 'staff'@'localhost';