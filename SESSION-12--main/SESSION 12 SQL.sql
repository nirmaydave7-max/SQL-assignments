CREATE TABLE Spotify_Artists (
    artist_id INT PRIMARY KEY,
    names VARCHAR(100),
    followers INT
);

INSERT INTO Spotify_Artists (artist_id, names, followers)
VALUES
(1, 'Arijit Singh', 98000000),
(2, 'Taylor Swift', 125000000),
(3, 'Ed Sheeran', 92000000),
(4, 'The Weeknd', 118000000),
(5, 'Dua Lipa', 76000000);
WITH topartists AS(SELECT artist_id,names,followers FROM Spotify_Artists order by followers desc limit 3)
 select*from topartists;
 CREATE TABLE FlipkartOrders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2)
);

INSERT INTO FlipkartOrders (order_id, user_id, order_date, total_amount)
VALUES
(101, 1, '2023-01-15', 1500.00),
(102, 2, '2023-01-28', 2200.00),
(103, 1, '2023-02-10', 1800.00),
(104, 3, '2023-02-25', 3200.00),
(105, 2, '2023-03-12', 2700.00),
(106, 4, '2023-03-20', 1900.00),
(107, 1, '2023-04-05', 4500.00),
(108, 5, '2023-04-18', 2800.00),
(109, 3, '2023-05-09', 3500.00),
(110, 2, '2023-05-21', 2100.00);
with monthly_totals as(select month(order_date) as month,sum(total_amount) as 
total_sales from FlipkartOrders group by month(order_date) order  by total_sales desc limit 1 )
select*from monthly_totals;
with recursive datelist as(select CURDATE() as day_date union all
select DATE_ADD(day_date,interval 1 day) from datelist where day_date<CURDATE()+INTERVAL 6 DAY)select*from datelist;
update restaurants set city="ahmedabad" where restaurant_id=2;
update restaurants set city="mumbai" where restaurant_id=3;
with average_rating as(select city,avg(rating) as avg_rating from restaurants group by city)
select*from average_rating where avg_rating>4;
CREATE TABLE IPLMatches (
    match_id INT PRIMARY KEY,
    team VARCHAR(50),
    runs INT,
    match_year INT
);

INSERT INTO IPLMatches (match_id, team, runs, match_year)
VALUES
(1, 'Chennai Super Kings', 220, 2023),
(2, 'Mumbai Indians', 210, 2023),
(3, 'Royal Challengers Bangalore', 240, 2023),
(4, 'Chennai Super Kings', 250, 2023),
(5, 'Mumbai Indians', 230, 2023),
(6, 'Royal Challengers Bangalore', 260, 2023),
(7, 'Chennai Super Kings', 280, 2023),
(8, 'Mumbai Indians', 240, 2023),
(9, 'Royal Challengers Bangalore', 270, 2023),
(10, 'Chennai Super Kings', 300, 2023),
(11, 'Mumbai Indians', 260, 2023),
(12, 'Royal Challengers Bangalore', 290, 2023),
(13, 'Chennai Super Kings', 320, 2023),
(14, 'Mumbai Indians', 280, 2023),
(15, 'Royal Challengers Bangalore', 310, 2023),
(16, 'Chennai Super Kings', 350, 2023),
(17, 'Mumbai Indians', 300, 2023),
(18, 'Royal Challengers Bangalore', 330, 2023),
(19, 'Delhi Capitals', 180, 2023),
(20, 'Delhi Capitals', 190, 2023);
INSERT INTO IPLMatches (match_id, team, runs, match_year)
VALUES
(21, 'Chennai Super Kings', 350, 2023),
(22, 'Chennai Super Kings', 310, 2023),
(23, 'Royal Challengers Bangalore', 360, 2023),
(24, 'Royal Challengers Bangalore', 320, 2023),
(25, 'Mumbai Indians', 520, 2023);
WITH teamruns as(select team,sum(runs) as total_runs from IPLMatches where match_year=2023 group by team )
select*from teamruns where total_runs>2000;