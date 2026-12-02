SELECT restaurant_name,rating FROM restaurants where rating>(select avg(rating) from restaurants);
select a.product_name,(select avg(b.price) from products_2 b where b.category=a.category) 
as avg_category_rice from products_2 a;
CREATE TABLE Users_6(
    user_id INT PRIMARY KEY,
    username VARCHAR(50)
);

INSERT INTO Users_6
VALUES
(1, 'Rahul'),
(2, 'Priya'),
(3, 'Amit'),
(4, 'Sneha'),
(5, 'Karan');
CREATE TABLE Playlists_3(
    playlist_id INT PRIMARY KEY,
    user_id INT,
    playlist_name VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES Users_6(user_id)
);

INSERT INTO Playlists_3
VALUES
(101, 1, 'Workout Mix'),
(102, 1, 'Travel Songs'),
(103, 1, 'Party Hits'),
(104, 2, 'Romantic'),
(105, 2, 'Study Music'),
(106, 3, 'Rock Classics'),
(107, 4, 'Sleep Playlist');
SELECT Users_6.username,p.playlist_count from Users_6 join
(select user_id,count(*) as Playlist_count from Playlists_3 
group by user_id) p on Users_6.user_id=p.user_id where
 Playlist_count>(select avg(playlist_count) from 
 (select user_id,count(*) as playlist_count from playlists_3 group by user_id)x);
 select user_id from food_orders where amount>(select avg(amount) from food_orders);
