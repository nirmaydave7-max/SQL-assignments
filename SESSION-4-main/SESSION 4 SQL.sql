CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(50),
    rating FLOAT
);

INSERT INTO Restaurants
VALUES
(1, 'Sunrise Cafe', 'Ahmedabad', 4.5),
(2, 'Coffee Cafe', 'Surat', 4.2),
(3, 'Spice House', 'Vadodara', 4.0),
(4, 'Moon Cafe', 'Mumbai', 4.8),
(5, 'Royal Dhaba', 'Delhi', 3.9);
SELECT*FROM restaurants where restaurant_name LIKE '%cafe';
CREATE TABLE Products_2(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO Products_2
VALUES
(101, 'Bluetooth Speaker', 'Electronics', 799),
(102, 'Wireless Mouse', 'Electronics', 499),
(103, 'Office Chair', 'Furniture', 1200),
(104, 'Smart Watch', 'Electronics', 1499),
(105, 'Laptop Bag', 'Accessories', 1700);
select*from products_2 where price between 500 and 1500;
select*from users where city in ( 'Ahmedabad', 'Surat','Vadodara');
CREATE TABLE Songs (
    song_id INT PRIMARY KEY,
    song_name VARCHAR(100),
    artist_name VARCHAR(100)
);

INSERT INTO Songs
VALUES
(1, 'Perfect', 'Ed Sheeran'),
(2, 'Believer', 'Imagine Dragons'),
(3, 'Shivers', 'Ed Sheeran'),
(4, 'Memories', 'Maroon 5'),
(5, 'Levitating', 'Dua Lipa');
select*from songs where artist_name like '%ar%';