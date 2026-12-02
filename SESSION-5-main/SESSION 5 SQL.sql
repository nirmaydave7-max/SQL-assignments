CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    payment_method VARCHAR(30),
    amount DECIMAL(10,2)
);

INSERT INTO Orders
VALUES
(1, 'Rahul', 'UPI', 450.00),
(2, 'Priya', 'Credit Card', 1200.00),
(3, 'Amit', 'Cash', 300.00),
(4, 'Sneha', 'UPI', 850.00),
(5, 'Karan', 'Debit Card', 650.00);
SELECT DISTINCT payment_method FROM orders;
CREATE TABLE Users_2 (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

INSERT INTO Users_2
VALUES
(1, 'Rahul', 'Ahmedabad', 22),
(2, 'Priya', 'Surat', 25),
(3, 'Amit', 'Ahmedabad', 21),
(4, 'Sneha', 'Vadodara', 24),
(5, 'Karan', 'Rajkot', 23);
SELECT CITY FROM USERS ORDER BY CITY ASC;
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    movie_name VARCHAR(100),
    customer_name VARCHAR(50),
    booking_date DATE
);

INSERT INTO Bookings
VALUES
(101, 'Pushpa 2', 'Rahul', '2026-06-20'),
(102, 'Kalki 2898 AD', 'Priya', '2026-06-22'),
(103, 'Jawan', 'Amit', '2026-06-25'),
(104, 'KGF Chapter 2', 'Sneha', '2026-06-27'),
(105, 'Salaar', 'Karan', '2026-06-28');
SELECT movie_name FROM bookings order by booking_date desc;

CREATE TABLE Products_2(
    id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    sold_count INT
);
describe products_2;
INSERT INTO Products_2
VALUES
(1, 'Wireless Mouse', 'Electronics', 1500),
(2, 'Bluetooth Speaker', 'Electronics', 2500),
(3, 'Office Chair', 'Furniture', 850),
(4, 'Smart Watch', 'Electronics', 3200),
(5, 'Laptop Bag', 'Accessories', 1200);
select product_name ,sold_count from products_2 order by sold_count desc;