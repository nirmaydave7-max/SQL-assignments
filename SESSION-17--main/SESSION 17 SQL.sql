CREATE TABLE FoodOrders (
    order_id INT PRIMARY KEY,
    total_amount DECIMAL(10,2)
);

INSERT INTO FoodOrders (order_id, total_amount) VALUES
(1, 150.00),
(2, 300.00),
(3, 550.75),
(4, 999.00),
(5, 1200.50);
SELECT total_amount,
 case 
when total_amount<300 then "small"
when total_amount>=300 and total_amount<=999 then "medium"
when total_amount>1000 then "large"
end as category
from FoodOrders;
CREATE TABLE Movies_3(
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    rating DECIMAL(3,1)
);

INSERT INTO Movies_3 (movie_id, title, rating) VALUES
(1, 'The Great Escape', 8.5),
(2, 'Silent Night', 6.2),
(3, 'Lost Horizon', 4.1),
(4, 'Rising Sun', 9.0),
(5, 'Ocean Drive', 7.5);
select rating,
case 
when rating>=8 then "blockbuster"
when rating>=5 and rating<=7.9 then "hit"
else "average"
end as popularity
from movies_3;
CREATE TABLE FlipkartProducts (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

INSERT INTO FlipkartProducts (product_id, product_name, price) VALUES
(1, 'Phone Case', 199.00),
(2, 'Bluetooth Speaker', 899.00),
(3, 'Wireless Mouse', 450.00),
(4, 'Smartwatch', 2500.00),
(5, 'Laptop Bag', 1200.00);
 select price,
 case 
 when price<500 then "budget"
 when price>500 and price<2000 then "standard"
 when price>2000 then "premium"
 end as price_category
 from FlipkartProducts;
 CREATE TABLE SpotifyTracks (
    track_id INT PRIMARY KEY,
    track_name VARCHAR(100),
    duration_seconds INT
);

INSERT INTO SpotifyTracks (track_id, track_name, duration_seconds) VALUES
(1, 'Quick Beat', 150),
(2, 'Sunset Vibes', 200),
(3, 'Long Road', 320),
(4, 'Chill Wave', 180),
(5, 'Deep End', 300);
select duration_seconds,
case
when duration_seconds<=180 then "short"
when duration_seconds>180 and duration_seconds<=300 then "medium"
when duration_seconds>300 then "long"
end as duration_label
from SpotifyTracks;
