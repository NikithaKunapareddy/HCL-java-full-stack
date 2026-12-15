-- MySQL practice: food delivery database
-- Run this script once in a MySQL client. It creates and selects the database.
CREATE DATABASE IF NOT EXISTS food_del_db;
USE food_del_db;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    city VARCHAR(50)
);

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100),
    price DECIMAL(10, 2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30),
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants (restaurant_id)
);

CREATE TABLE order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders (order_id),
    FOREIGN KEY (item_id) REFERENCES menu_items (item_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

-- Check the menu_items table definition.
DESCRIBE menu_items;

-- Insert customers.
INSERT INTO customers (customer_name, phone, city)
VALUES
    ('Rahul', '9876543210', 'Hyderabad'),
    ('Nikitha', '9876543211', 'Guntur'),
    ('Arjun', '9876543212', 'Vijayawada');

-- Insert restaurants.
INSERT INTO restaurants (restaurant_name, city)
VALUES
    ('Paradise', 'Hyderabad'),
    ('Mehfil', 'Guntur');

-- Insert menu items before order_items so all foreign keys can be satisfied.
INSERT INTO menu_items (restaurant_id, item_name, price)
VALUES
    (1, 'Chicken Biryani', 250.00),
    (1, 'Paneer Biryani', 200.00),
    (2, 'Veg Biryani', 150.00);

-- Insert orders.
INSERT INTO orders (customer_id, restaurant_id, order_date, status, total_amount)
VALUES
    (1, 1, '2026-12-15', 'Completed', 500.00),
    (2, 2, '2026-12-15', 'Pending', 300.00);

-- Insert payments.
INSERT INTO payments (order_id, payment_method, payment_status, amount)
VALUES
    (1, 'UPI', 'Paid', 500.00),
    (2, 'Cash', 'Pending', 300.00);

-- Insert items for each order.
INSERT INTO order_items (order_id, item_id, quantity)
VALUES
    (1, 1, 2),
    (2, 3, 2);

-- Read all rows from each table.
SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM orders;
SELECT * FROM menu_items;
SELECT * FROM payments;
SELECT * FROM order_items;

-- WHERE: find customers in one city.
SELECT *
FROM customers
WHERE city = 'Hyderabad';

-- IN: match any city in the list.
SELECT *
FROM customers
WHERE city IN ('Hyderabad', 'Guntur');

-- BETWEEN: the endpoints are included.
SELECT *
FROM menu_items
WHERE price BETWEEN 150.00 AND 250.00;

SELECT *
FROM orders
WHERE order_date BETWEEN '2026-12-01' AND '2026-12-31';

-- LIKE: % matches any number of characters; _ matches one character.
SELECT *
FROM menu_items
WHERE item_name LIKE '%Biryani%';

SELECT *
FROM customers
WHERE customer_name LIKE 'N%';

-- Join related tables to see what each customer ordered.
SELECT
    o.order_id,
    c.customer_name,
    r.restaurant_name,
    mi.item_name,
    oi.quantity,
    o.status,
    o.total_amount
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN menu_items AS mi ON mi.item_id = oi.item_id
ORDER BY o.order_id, mi.item_id;

-- UPDATE example: uncomment to change a customer's city.
-- UPDATE customers
-- SET city = 'Hyderabad'
-- WHERE customer_id = 2;

-- DELETE example: uncomment to remove one order item.
-- DELETE FROM order_items
-- WHERE order_id = 2 AND item_id = 3;

-- TRUNCATE TABLE restaurants is intentionally not run here: restaurants is
-- referenced by orders and menu_items, and the sample data also references it.
