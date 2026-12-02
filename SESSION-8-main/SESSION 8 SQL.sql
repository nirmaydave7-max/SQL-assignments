CREATE TABLE Users_3(
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO Users_3
VALUES
(1, 'Rahul', 'Ahmedabad'),
(2, 'Priya', 'Surat'),
(3, 'Amit', 'Vadodara'),
(4, 'Sneha', 'Rajkot');
CREATE TABLE Orders_1(
    order_id INT PRIMARY KEY,
    user_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

INSERT INTO Orders_1
VALUES
(101, 1, 'Pizza', 450.00),
(102, 2, 'Burger', 250.00),
(103, 1, 'Cold Drink', 80.00),
(104, 3, 'Biryani', 350.00),
(105, 2, 'Fries', 120.00);
SELECT users_3.username,orders_1.product from users_3 inner join orders_1 on users_3.user_id=orders_1.user_id;
SELECT users_3.username,orders_1.product from users_3 left join orders_1 on users_3.user_id=orders_1.user_id;
SELECT users_3.username,orders_1.product from users_3 right join orders_1 on users_3.user_id=orders_1.user_id;
set foreign_key_checks=0;
delete from users_3 where user_id=2;
set foreign_key_checks=1;
SELECT users_3.username,orders_1.product from users_3 right join orders_1 on users_3.user_id=orders_1.user_id;
CREATE TABLE CustomerSegments (
    segment_id INT PRIMARY KEY,
    segment_name VARCHAR(50)
);

INSERT INTO CustomerSegments
VALUES
(1, 'Gold'),
(2, 'Silver'),
(3, 'Bronze');
ALTER TABLE users_3 
add segment_id int;
alter table users_3
add constraint fk_segment
foreign key(segment_id)
references customersegments(segment_id);
update users_3
set segment_id=1
where user_id=1;
update users_3
set segment_id=2
where user_id=2;
update users_3
set segment_id=3
where user_id=3;
update users_3
set segment_id=2
where user_id=4;
select users_3.username,customersegments.segment_name,orders_1.amount from users_3
 left join customersegments on users_3.segment_id=customersegments.segment_id
left join orders_1 on users_3.user_id=orders_1.user_id;