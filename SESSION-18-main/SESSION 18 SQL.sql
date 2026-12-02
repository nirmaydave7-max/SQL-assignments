CREATE TABLE Restaurants_1 (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO Restaurants_1 (restaurant_id, restaurant_name, city) VALUES
(1, 'Spice Villa', 'Mumbai'),
(2, 'Curry House', 'Delhi'),
(3, 'Pizza Point', 'Bangalore'),
(4, 'Tandoori Nights', 'Pune'),
(5, 'Sushi Central', 'Mumbai');
CREATE TABLE Reviews (
    review_id INT PRIMARY KEY,
    restaurant_id INT,
    rating DECIMAL(2,1),
    review_date DATE,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

INSERT INTO Reviews (review_id, restaurant_id, rating, review_date) VALUES
(1, 1, 4.5, '2026-06-10'),
(2, 1, 4.2, '2026-06-15'),
(3, 2, 3.8, '2026-06-12'),
(4, 3, 4.8, '2026-06-20'),
(5, 3, 4.6, '2026-06-25'),
(6, 4, 3.5, '2026-06-18'),
(7, 5, 4.1, '2026-06-22'),
(8, 5, 4.3, '2026-06-28');
CREATE VIEW topratedrestaurants AS
SELECT restaurant_name,avg(rating) as avg_rating,count(review_id) as total_reviews
from Restaurants_1 r join Reviews rv on r.restaurant_id=rv.restaurant_id
group by r.restaurant_name
having avg(rv.rating)>4.0;
select*from topratedrestaurants;
alter view topratedrestaurants as
select restaurant_name,avg(rating) as avg_rating,count(review_id) as total_reviews,city 
from restaurants_1 r inner join reviews rv on r.restaurant_id=rv.restaurant_id
group by r.restaurant_name,r.city
having avg(rv.rating)>4.0;
select*from topratedrestaurants;
CREATE TABLE Orders_5 (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO Orders_5 (order_id, order_date, amount) VALUES
(1, '2026-07-01', 450.00),
(2, '2026-07-01', 320.50),
(3, '2026-07-03', 780.00),
(4, '2026-07-05', 199.00),
(5, '2026-07-10', 600.00),
(6, '2026-06-01', 500.00),
(7, '2026-07-12', 275.00),
(8, '2026-07-12', 890.00);
create view Dailyordersummary_1 as select Order_date,count(order_id) as number_of_orders ,sum(amount) as revenue 
from Orders_5 where order_date>=now()-interval 30 day group by order_date;
select*from Dailyordersummary_1;

#| Good Practice                                  | Flipkart Example                                                                                                                   |
#| ---------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
#| **1. Select only the required columns**        | Create a sales view with only `order_date`, `category`, and `sales_amount` instead of exposing every column from the orders table. |
#| **2. Use clear and meaningful column aliases** | Rename `SUM(order_amount)` as `total_sales` so the dashboard clearly shows the metric without confusion.                           |
#| **3. Apply necessary filters in the view**     | Create a view that includes only completed Flipkart orders from the last 30 days to improve dashboard relevance and performance.   |
