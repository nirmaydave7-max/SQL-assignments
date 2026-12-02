CREATE TABLE Orders_2 (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_amount DECIMAL(10,2),
    app_name VARCHAR(50)
);

INSERT INTO Orders_2 (order_id, user_id, order_amount, app_name)
VALUES
(101, 1, 450.00, 'Zomato'),
(102, 2, 320.00, 'Swiggy'),
(103, 1, 780.00, 'Flipkart'),
(104, 3, 1250.00, 'Amazon'),
(105, 2, 600.00, 'Zomato'),
(106, 4, 980.00, 'Swiggy'),
(107, 3, 1500.00, 'Flipkart'),
(108, 5, 430.00, 'Amazon'),
(109, 1, 820.00, 'Zomato'),
(110, 4, 560.00, 'Flipkart');
SELECT order_amount,sum(order_amount)over () as total_order_amount from Orders_2;
select order_id,order_amount,avg(order_amount) over(partition by user_id) as average_amount from Orders_2;
select song_id,duration,sum(duration) over(partition by user_id) as total_duration from playlist_1;
CREATE TABLE MovieRatings (
    rating_id INT PRIMARY KEY,
    user_id INT,
    movie_name VARCHAR(100),
    rating INT
);

INSERT INTO MovieRatings (rating_id, user_id, movie_name, rating)
VALUES
(1, 101, 'Inception', 5),
(2, 102, 'Inception', 4),
(3, 103, 'Inception', 5),

(4, 104, 'Interstellar', 5),
(5, 105, 'Interstellar', 4),
(6, 106, 'Interstellar', 3),

(7, 107, 'Avatar', 4),
(8, 108, 'Avatar', 5),
(9, 109, 'Avatar', 3),

(10, 110, 'Titanic', 5),
(11, 111, 'Titanic', 4),
(12, 112, 'Titanic', 4);
CREATE TABLE MovieRatings (
    rating_id INT PRIMARY KEY,
    user_id INT,
    movie_name VARCHAR(100),
    rating INT
);

INSERT INTO MovieRatings (rating_id, user_id, movie_name, rating)
VALUES
(1, 101, 'Inception', 5),
(2, 102, 'Inception', 4),
(3, 103, 'Inception', 5),

(4, 104, 'Interstellar', 5),
(5, 105, 'Interstellar', 4),
(6, 106, 'Interstellar', 3),

(7, 107, 'Avatar', 4),
(8, 108, 'Avatar', 5),
(9, 109, 'Avatar', 3),

(10, 110, 'Titanic', 5),
(11, 111, 'Titanic', 4),
(12, 112, 'Titanic', 4);
select movie_name,rating,avg(rating) over(partition by movie_name) from MovieRatings;
select movie_name,rating,rating-avg(rating) over(partition by movie_name) as difference from MovieRatings;