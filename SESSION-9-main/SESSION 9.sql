CREATE TABLE influencers (
    influencer_id INT PRIMARY KEY,
    influencer_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO influencers
VALUES
(1, 'Rahul', 'Ahmedabad'),
(2, 'Priya', 'Surat'),
(3, 'Amit', 'Mumbai'),
(4, 'Sneha', 'Pune');
CREATE TABLE brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO brands
VALUES
(101, 'Nike', 'Ahmedabad'),
(102, 'Adidas', 'Delhi'),
(103, 'Puma', 'Mumbai'),
(104, 'Zara', 'Jaipur');
alter table brands
add column influencer_id int;
update brands
set influencer_id=1
where brand_id=101;
update brands
set influencer_id=2
where brand_id=102;
update brands
set influencer_id=3
where brand_id=103;
update brands
set influencer_id=4
where brand_id=104;
alter table brands 
add constraint fk_influencer_id foreign key(influencer_id) references influencers(influencer_id);

select influencers.influencer_name,brands.brand_name from influencers left join brands on influencers.city=brands.city union 
select influencers.influencer_name,brands.brand_name from influencers right join brands on  influencers.city=brands.city;
CREATE TABLE playlists (
    id INT PRIMARY KEY,
    playlist_name VARCHAR(50),
    parent_playlist_id INT
);

INSERT INTO playlists
VALUES
(1, 'Workout', NULL),
(2, 'Morning Workout', 1),
(3, 'Evening Workout', 1),
(4, 'Relax', NULL),
(5, 'Sleep Songs', 4);
select a.playlist_name,b.parent_playlist_id from playlists a,playlists b where a.id=b.id;
CREATE TABLE users_4(
    user_id INT PRIMARY KEY,
    user_name VARCHAR(50)
);

INSERT INTO users_4
VALUES
(1, 'Rahul'),
(2, 'Priya'),
(3, 'Amit'),
(4, 'Sneha');
CREATE TABLE offers (
    offer_id INT PRIMARY KEY,
    offer_title VARCHAR(100)
);

INSERT INTO offers
VALUES
(101, '10% Off'),
(102, 'Buy 1 Get 1'),
(103, 'Free Delivery'),
(104, 'Flat ₹500 Off');
select users_4.user_name,offers.offer_title from users_4 cross join offers;
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO employees
VALUES
(1, 'Rohan', NULL),
(2, 'Amit', 1),
(3, 'Priya', 1),
(4, 'Sneha', 2),
(5, 'Karan', 2);
select a.name,b.name from employees b join employees a where a.id=b.manager_id;
CREATE TABLE users_5(
    user_id INT PRIMARY KEY,
    user_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO users_5
VALUES
(1, 'Rahul', 'Ahmedabad'),
(2, 'Priya', 'Ahmedabad'),
(3, 'Amit', 'Surat'),
(4, 'Sneha', 'Surat'),
(5, 'Karan', 'Mumbai');
select a.user_name,b.user_name from users_5 a join users_5 b where a.city=b.city and a.user_id<b.user_id;