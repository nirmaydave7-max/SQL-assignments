CREATE TABLE food_orders_1(
    order_id INT PRIMARY KEY,
    user_id INT,
    restaurant_name VARCHAR(100),
    amount DECIMAL(10,2)
);

INSERT INTO food_orders_1
VALUES
(101, 1, 'Dominos', 450.00),
(102, 2, 'Pizza Hut', 600.00),
(103, 1, 'KFC', 350.00),
(104, 3, 'McDonalds', 250.00),
(105, 2, 'Burger King', 700.00);
SELECT COUNT(order_id) as total_orders from food_orders_1 group by user_id;
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50)
);

INSERT INTO transactions
VALUES
(1001, 1, 500.00, 'UPI'),
(1002, 2, 1200.00, 'Credit Card'),
(1003, 1, 300.00, 'UPI'),
(1004, 3, 800.00, 'Debit Card'),
(1005, 2, 450.00, 'Credit Card');
select sum(amount) as toral_amount from transactions group by payment_method;
CREATE TABLE movies_2 (
    movie_id INT PRIMARY KEY,
    genre VARCHAR(50),
    box_office_collection DECIMAL(10,2)
);

INSERT INTO movies_2
VALUES
(1, 'Action', 15.50),
(2, 'Comedy', 8.20),
(3, 'Action', 12.80),
(4, 'Drama', 11.40),
(5, 'Comedy', 5.60);
select genre,sum(box_office_collection) from movies_2 group by genre having sum(box_office_collection)>10; 
CREATE TABLE playlist_1 (
    playlist_id INT,
    user_id INT,
    song_id INT,
    duration INT
);

INSERT INTO playlist_1
VALUES
(1, 101, 1001, 2400),
(1, 101, 1002, 3000),
(2, 102, 1003, 1800),
(2, 102, 1004, 2600),
(3, 103, 1005, 7500);
select user_id,sum(duration) as total_duration from playlist_1 group by user_id having sum(duration)>7200;