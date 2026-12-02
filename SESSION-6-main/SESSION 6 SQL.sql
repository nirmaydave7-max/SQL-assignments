CREATE TABLE food_orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO food_orders
VALUES
(101, 1, 350.50),
(102, 2, 420.00),
(103, 1, 180.75),
(104, 3, 550.00),
(105, 2, 275.25);
SELECT SUM(amount) FROM food_orders;
CREATE TABLE spotify_playlists (
    playlist_id INT,
    user_id INT,
    song_id INT
);

INSERT INTO spotify_playlists
VALUES
(1, 101, 1001),
(1, 101, 1002),
(2, 102, 1003),
(2, 102, 1004),
(3, 103, 1005);
select count(song_id) from spotify_playlists;
CREATE TABLE bookmyshow_reviews (
    review_id INT PRIMARY KEY,
    movie_id INT,
    rating DECIMAL(3,1)
);

INSERT INTO bookmyshow_reviews
VALUES
(1, 201, 4.5),
(2, 201, 3.8),
(3, 202, 4.2),
(4, 202, 5.0),
(5, 203, 3.5);
select round(avg(rating),1) as average_rating from bookmyshow_reviews;
CREATE TABLE paytm_transactions (
    txn_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO paytm_transactions
VALUES
(1001, 1, 250.00),
(1002, 1, 1500.00),
(1003, 2, 800.00),
(1004, 2, 120.00),
(1005, 3, 2200.00);
select max(amount) from paytm_transactions;
select min(amount) from paytm_transactions;
CREATE TABLE myntra_orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    total_price DECIMAL(10,2)
);

INSERT INTO myntra_orders
VALUES
(501, 1, 1299.00),
(502, 1, 799.00),
(503, 2, 2499.00),
(504, 2, 1599.00),
(505, 3, 999.00);
select count(order_id),round(avg(total_price),2) as average_price,max(total_price) as  price from myntra_orders group by user_id;