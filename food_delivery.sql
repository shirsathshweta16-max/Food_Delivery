CREATE DATABASE food_delivery;
USE food_delivery;

DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
customer_id INT,
name VARCHAR(50),
phone VARCHAR(15),
city VARCHAR(30)
);
DESCRIBE customers;
SHOW TABLES;
ALTER TABLE customers
ADD PRIMARY KEY (customer_id);

INSERT INTO customers
(customer_id,name,phone,city)
VALUES
(101,'pushpa','9837478976','pune');
INSERT INTO customers
(customer_id,name,phone,city)
VALUES
(102,'mansi','8275367895','marunji');

INSERT INTO customers
(customer_id,name,phone,city)
VALUES
(103,'pankaj','8765367895','nashik');

SELECT*
FROM customers
WHERE city='marunji';
CREATE TABLE restaurants(
restaurant_id INT PRIMARY KEY,
restaurant_name VARCHAR(50),
city VARCHAR(30),
rating DECIMAL(2,1)
);

INSERT INTO restaurants
VALUES
(1,'Hotel Heritage','pune',4.5),
(2,'Hotel Sai','mumbai',4.2),
(3,'Spice Garden','pune',4.7);
SELECT*FROM restaurants;

CREATE TABLE food_items(
item_id INT PRIMARY KEY,
restraurant_id INT,
item_name VARCHAR(50),
price DECIMAl(8.2)
);
DESCRIBE restaurants;
SHOW CREATE TABLE restaurants;
INSERT INTO food_items
VALUES
(201,1,'Palak Paneer',220.00),
(202,1,'Sev Bhaji',180.00),
(203,2,'biryani',250.00),
(204,3,'Pizza',200.00);
SELECT*FROM food_items;
DESCRIBE restaurants;
DESCRIBE food_items;
SELECT DATABASE();
SHOW CREATE TABLE food_delivery.restaurants;
SHOW CREATE TABLE food_delivery.food_items;
SHOW COLUMNS FROM food_delivery.food_items;
ALTER TABLE food_delivery.food_items
ADD INDEX idx_restaurant_id (restaurant_id);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATE,
    total_amount DECIMAL(8,2),
    status VARCHAR(20)
);
INSERT INTO orders
VALUES
(301, 101, 1, '2026-12-20', 400.00, 'Delivered'),
(302, 102, 2, '2026-12-21', 250.00, 'Pending'),
(303, 103, 3, '2026-12-22', 500.00, 'Delivered'),
(304, 104, 1, '2026-12-23', 350.00, 'Cancelled');
SELECT*FROM orders;
CREATE TABLE order_details (
    detail_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    item_price DECIMAL(8,2)
);
INSERT INTO order_details
VALUES
(1, 301, 201, 2, 220.00),
(2, 301, 202, 1, 180.00),
(3, 302, 203, 1, 250.00),
(4, 303, 204, 2, 200.00),
(5, 304, 201, 1, 220.00);
SELECT*FROM order_details;
SHOW TABLES;
SHOW TABLES FROM food_delivery;
SHOW TABLES;
SELECT TABLE_NAME
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'food_delivery';
SELECT*FROM orders;
SELECT
orders.order_id,
customers.name,
restaurants.restaurant_name,
orders.total_amount,
orders.status
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN restaurants
ON orders.restaurant_id = restaurants.restaurant_id;
SELECT
order_details.order_id,
food_items.item_name,
order_details.quantity,
order_details.item_price
FROM order_details
JOIN food_items
ON order_details.item_id = food_items.item_id;
SELECT
restaurants.restaurant_name,
SUM(orders.total_amount) AS total_sales
FROM orders
JOIN restaurants
ON orders.restaurant_id = restaurants.restaurant_id
GROUP BY restaurants.restaurant_name;
SELECT*FROM orders WHERE status='Delivered';
SELECT COUNT(*)AS total_orders FROM orders;
SELECT MAX(total_amount)AS highes_order FROM orders;
SELECT AVG(total_amount)AS average_order FROM orders;
SELECT*FROM orders ORDER BY total_amount ASC;
SELECT*FROM orders ORDER BY total_amount DESC;
SELECT
restaurants.restaurant_name,
SUM(orders.total_amount) AS total_sales
FROM orders
JOIN restaurants
ON orders.restaurant_id = restaurants.restaurant_id
GROUP BY restaurants.restaurant_name
HAVING SUM(orders.total_amount) > 300;
SHOW TABLES;
SELECT*FROM customers;
SELECT*FROM restaurants;
SELECT*FROM food_items;
SELECT*FROM orders;
SHOW COLUMNS FROM food_delivery.food_items;
SHOW COLUMNS FROM food_delivery.restaurants;
SELECT DATABASE();