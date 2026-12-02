CREATE TABLE Orders_4 (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO Orders_4(order_id, user_id, order_date, total_amount)
VALUES
(101, 1, '2024-01-10', 450.00),
(102, 1, '2024-02-05', 780.00),
(103, 1, '2024-03-12', 620.00),

(104, 2, '2024-01-18', 320.00),
(105, 2, '2024-02-20', 900.00),
(106, 2, '2024-03-08', 550.00),

(107, 3, '2024-01-25', 1100.00),
(108, 3, '2024-02-15', 650.00),

(109, 4, '2024-03-01', 430.00),
(110, 4, '2024-03-18', 720.00);
SELECT order_id,user_id,order_date,total_amount,Row_number() over(order by order_id)as rn from Orders_4;
CREATE TABLE Songs_2 (
    song_id INT PRIMARY KEY,
    artist VARCHAR(100),
    streams INT
);

INSERT INTO Songs_2 (song_id, artist, streams)
VALUES
-- Arijit Singh
(1, 'Arijit Singh', 950000),
(2, 'Arijit Singh', 1200000),
(3, 'Arijit Singh', 1200000),
(4, 'Arijit Singh', 800000),

-- Taylor Swift
(5, 'Taylor Swift', 2000000),
(6, 'Taylor Swift', 1800000),
(7, 'Taylor Swift', 1800000),
(8, 'Taylor Swift', 1500000),

-- Ed Sheeran
(9, 'Ed Sheeran', 1700000),
(10, 'Ed Sheeran', 1500000),
(11, 'Ed Sheeran', 1500000),
(12, 'Ed Sheeran', 900000);
select artist,streams,RANK() over(partition by artist order by streams desc) as RANKING FROM Songs_2;
CREATE TABLE Movies_4 (
    movie_id INT PRIMARY KEY,
    genre VARCHAR(50),
    rating DECIMAL(3,1)
);

INSERT INTO Movies_4 (movie_id, genre, rating)
VALUES
-- Action
(1, 'Action', 9.5),
(2, 'Action', 8.8),
(3, 'Action', 8.8),
(4, 'Action', 7.9),

-- Comedy
(5, 'Comedy', 9.2),
(6, 'Comedy', 8.7),
(7, 'Comedy', 8.7),
(8, 'Comedy', 7.8),

-- Drama
(9, 'Drama', 9.6),
(10, 'Drama', 9.1),
(11, 'Drama', 9.1),
(12, 'Drama', 8.5);
select movie_id,rating,dense_rank() over(partition by genre order by rating desc) as ranking from movies_4;
CREATE TABLE Influencers_2 (
    id INT PRIMARY KEY,
    platform VARCHAR(50),
    followers INT
);

INSERT INTO Influencers_2 (id, platform, followers)
VALUES
-- Instagram
(1, 'Instagram', 980000),
(2, 'Instagram', 1250000),
(3, 'Instagram', 760000),
(4, 'Instagram', 1100000),

-- YouTube
(5, 'YouTube', 2100000),
(6, 'YouTube', 1800000),
(7, 'YouTube', 2500000),
(8, 'YouTube', 1600000),

-- Facebook
(9, 'Facebook', 650000),
(10, 'Facebook', 920000),
(11, 'Facebook', 810000),
(12, 'Facebook', 730000);
with topinfluencers as(select id,platform,followers,row_number() 
over(partition by platform order by followers desc) as rn from Influencers_2)
select*from topinfluencers where rn <=3; 