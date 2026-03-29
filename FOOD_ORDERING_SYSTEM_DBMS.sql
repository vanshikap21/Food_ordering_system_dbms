-- CREATE DATABASE FoodOrderingSystem;
-- USE FoodOrderingSystem;
-- CREATE TABLE Users (
--     user_id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(100) NOT NULL,
--     email VARCHAR(100) UNIQUE,
--     phone VARCHAR(15) UNIQUE,
--     password VARCHAR(100),
--     role ENUM('Customer', 'Admin') DEFAULT 'Customer',
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- Addresses (1 user → many addresses)

-- CREATE TABLE Address (
--     address_id INT PRIMARY KEY AUTO_INCREMENT,
--     user_id INT,
--     address_line TEXT,
--     city VARCHAR(50),
--     pincode VARCHAR(10),
--     FOREIGN KEY (user_id) REFERENCES Users(user_id)
-- );

-- CREATE TABLE Restaurants (
--     restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(100),
--     location VARCHAR(100),
--     rating DECIMAL(2,1),
--     is_active BOOLEAN DEFAULT TRUE
-- );

-- CREATE TABLE Categories (
--     category_id INT PRIMARY KEY AUTO_INCREMENT,
--     category_name VARCHAR(50)
-- );

-- CREATE TABLE MenuItems (
--     item_id INT PRIMARY KEY AUTO_INCREMENT,
--     restaurant_id INT,
--     category_id INT,
--     item_name VARCHAR(100),
--     price DECIMAL(10,2),
--     is_available BOOLEAN DEFAULT TRUE,
--     FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
--     FOREIGN KEY (category_id) REFERENCES Categories(category_id)
-- );

-- CREATE TABLE Cart (
--     cart_id INT PRIMARY KEY AUTO_INCREMENT,
--     user_id INT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (user_id) REFERENCES Users(user_id)
-- );

-- CREATE TABLE CartItems (
--     cart_id INT,
--     item_id INT,
--     quantity INT,
--     PRIMARY KEY (cart_id, item_id),
--     FOREIGN KEY (cart_id) REFERENCES Cart(cart_id),
--     FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
-- );

-- CREATE TABLE Orders (
--     order_id INT PRIMARY KEY AUTO_INCREMENT,
--     user_id INT,
--     address_id INT,
--     restaurant_id INT,
--     order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
--     total_amount DECIMAL(10,2),
--     status ENUM('Pending', 'Confirmed', 'Preparing', 'Out for Delivery', 'Delivered', 'Cancelled'),
--     FOREIGN KEY (user_id) REFERENCES Users(user_id),
--     FOREIGN KEY (address_id) REFERENCES Address(address_id),
--     FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
-- );

-- CREATE TABLE OrderItems (
--     order_id INT,
--     item_id INT,
--     quantity INT,
--     price DECIMAL(10,2),
--     PRIMARY KEY (order_id, item_id),
--     FOREIGN KEY (order_id) REFERENCES Orders(order_id),
--     FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
-- );

-- CREATE TABLE Delivery (
--     delivery_id INT PRIMARY KEY AUTO_INCREMENT,
--     order_id INT,
--     delivery_partner VARCHAR(100),
--     status ENUM('Assigned', 'Picked', 'On the Way', 'Delivered'),
--     delivery_time DATETIME,
--     FOREIGN KEY (order_id) REFERENCES Orders(order_id)
-- );

-- CREATE TABLE Payments (
--     payment_id INT PRIMARY KEY AUTO_INCREMENT,
--     order_id INT,
--     amount DECIMAL(10,2),
--     payment_method ENUM('UPI', 'Card', 'Cash'),
--     payment_status ENUM('Pending', 'Paid', 'Failed'),
--     FOREIGN KEY (order_id) REFERENCES Orders(order_id)
-- );

-- CREATE TABLE Reviews (
--     review_id INT PRIMARY KEY AUTO_INCREMENT,
--     user_id INT,
--     restaurant_id INT,
--     rating INT CHECK (rating BETWEEN 1 AND 5),
--     comment TEXT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (user_id) REFERENCES Users(user_id),
--     FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
-- );

-- INSERT INTO Users (name, email, phone, password)
-- VALUES ('Vanshika', 'vanshika@gmail.com', '9999999999', '1234');

-- INSERT INTO Address (user_id, address_line, city, pincode)
-- VALUES (1, 'Street 1', 'Delhi', '110001');

-- INSERT INTO Restaurants (name, location, rating)
-- VALUES ('Dominos', 'Delhi', 4.5);

-- INSERT INTO Categories (category_name)
-- VALUES ('Pizza'), ('Fast Food');

-- INSERT INTO MenuItems (restaurant_id, category_id, item_name, price)
-- VALUES (1, 1, 'Cheese Pizza', 299);

-- INSERT INTO Orders (user_id, address_id, restaurant_id, total_amount, status)
-- VALUES (1, 1, 1, 299, 'Pending');

-- INSERT INTO OrderItems VALUES (1, 1, 1, 299);

-- INSERT INTO Payments (order_id, amount, payment_method, payment_status)
-- VALUES (1, 299, 'UPI', 'Paid');

-- INSERT INTO Delivery (order_id, delivery_partner, status)
-- VALUES (1, 'Rahul', 'On the Way');

-- INSERT INTO Reviews (user_id, restaurant_id, rating, comment)
-- VALUES (1, 1, 5, 'Amazing food!');

-- SELECT u.name, r.name AS restaurant, m.item_name, oi.quantity
-- FROM Orders o
-- JOIN Users u ON o.user_id = u.user_id
-- JOIN Restaurants r ON o.restaurant_id = r.restaurant_id
-- JOIN OrderItems oi ON o.order_id = oi.order_id
-- JOIN MenuItems m ON oi.item_id = m.item_id;

-- SELECT SUM(amount) AS Total_Revenue
-- FROM Payments
-- WHERE payment_status = 'Paid';

-- INSERT INTO Users (name, email, phone, password, role) VALUES
-- ('Rahul Sharma', 'rahul@gmail.com', '9876543210', '1234', 'Customer'),
-- ('Priya Singh', 'priya@gmail.com', '9876501234', '1234', 'Customer'),
-- ('Amit Verma', 'amit@gmail.com', '9123456780', '1234', 'Customer'),
-- ('Admin User', 'admin@gmail.com', '9000000000', 'admin', 'Admin');

-- INSERT INTO Address (user_id, address_line, city, pincode) VALUES
-- (2, 'Street 22, Rohini', 'Delhi', '110085'),
-- (3, 'MG Road', 'Gurgaon', '122001'),
-- (4, 'Sector 15', 'Noida', '201301');

-- INSERT INTO Restaurants (name, location, rating) VALUES
-- ('Pizza Hut', 'Delhi', 4.2),
-- ('KFC', 'Noida', 4.0),
-- ('Burger King', 'Gurgaon', 4.1),
-- ('Subway', 'Delhi', 4.3);

-- INSERT INTO Categories (category_name) VALUES
-- ('Burgers'),
-- ('Drinks'),
-- ('Desserts');

-- INSERT INTO MenuItems (restaurant_id, category_id, item_name, price) VALUES
-- (1, 1, 'Veg Pizza', 250),
-- (1, 1, 'Farmhouse Pizza', 350),
-- (2, 2, 'Chicken Bucket', 500),
-- (2, 2, 'Zinger Burger', 200),
-- (3, 2, 'Whopper Burger', 220),
-- (3, 3, 'Cold Drink', 50),
-- (4, 2, 'Veg Sub', 180),
-- (4, 3, 'Chocolate Cookie', 90);

-- INSERT INTO Cart (user_id) VALUES
-- (2),
-- (3),
-- (4);

-- INSERT INTO CartItems VALUES
-- (1, 1, 2),
-- (1, 2, 1),
-- (2, 3, 1),
-- (3, 5, 2);

-- INSERT INTO Orders (user_id, address_id, restaurant_id, total_amount, status) VALUES
-- (2, 2, 1, 600, 'Delivered'),
-- (3, 3, 2, 500, 'Out for Delivery'),
-- (4, 4, 3, 440, 'Preparing'),
-- (1, 1, 1, 299, 'Confirmed');

-- INSERT INTO OrderItems VALUES
-- (2, 1, 2, 250),
-- (2, 2, 1, 350),
-- (3, 3, 1, 500),
-- (4, 5, 2, 220),
-- (5, 1, 1, 299);

-- INSERT INTO Payments (order_id, amount, payment_method, payment_status) VALUES
-- (2, 600, 'Card', 'Paid'),
-- (3, 500, 'UPI', 'Paid'),
-- (4, 440, 'Cash', 'Pending'),
-- (5, 299, 'UPI', 'Paid');

-- INSERT INTO Delivery (order_id, delivery_partner, status) VALUES
-- (2, 'Rohit', 'Delivered'),
-- (3, 'Suresh', 'On the Way'),
-- (4, 'Ankit', 'Picked'),
-- (5, 'Rahul', 'Assigned');

-- INSERT INTO Reviews (user_id, restaurant_id, rating, comment) VALUES
-- (2, 1, 5, 'Amazing pizza!'),
-- (3, 2, 4, 'Good taste'),
-- (4, 3, 3, 'Average service'),
-- (1, 1, 5, 'Loved it!');

-- SELECT * FROM Users;
-- SELECT * FROM Orders;
