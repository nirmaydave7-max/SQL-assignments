SELECT NOW() AS CURRENT_DATE_AND_TIME;
DROP TABLE DATED_ORDERS;
CREATE TABLE DATED_ORDERS (ORDER_DATE DATE);
INSERT INTO DATED_ORDERS VALUES 
('2025-06-23'),
('2022-04-22'),
('2021-10-12'),
('2010-10-10'),
('2026-10-04');
SELECT ORDER_DATE,YEAR(ORDER_DATE),MONTH(ORDER_DATE),DAY(ORDER_DATE) FROM DATED_ORDERS;
CREATE TABLE Deliveries (
    delivery_id INT PRIMARY KEY,
    delivery_date DATE
);

INSERT INTO Deliveries
VALUES
(1, '2026-07-10'),
(2, '2026-07-15'),
(3, '2026-07-20'),
(4, '2026-08-01'),
(5, '2026-08-10');
SELECT delivery_date,date_sub(delivery_date,interval 2 day) as Expected_pickup_date from Deliveries;
CREATE TABLE Subscriptions (
    user_id INT,
    start_date DATE,
    end_date DATE
);

INSERT INTO Subscriptions
VALUES
(101, '2026-01-01', '2026-01-31'),
(102, '2026-02-10', '2026-03-12'),
(103, '2026-04-01', '2026-04-20'),
(104, '2026-05-15', '2026-06-15'),
(105, '2026-06-01', '2026-07-01');
select user_id,start_date,end_date,datediff(end_date,start_date) as duration from Subscriptions;
CREATE TABLE AppLogins (
    user_id INT PRIMARY KEY,
    last_login_date DATE
);

INSERT INTO AppLogins
VALUES
(101, '2026-05-20'),
(102, '2026-06-25'),
(103, '2026-04-15'),
(104, '2026-07-01'),
(105, '2026-03-30');
select user_id,last_login_date,datediff(now(),last_login_date) as difference from AppLogins
 where datediff(now(),last_login_date)>=30;