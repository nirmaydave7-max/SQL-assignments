CREATE TABLE AppOrders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    amount DECIMAL(10,2),
    order_date DATE
);

INSERT INTO AppOrders
VALUES
(101, 'Rahul', 450.00, '2026-06-01'),
(102, 'Priya', 320.00, '2026-06-02'),
(103, 'Amit', 600.00, '2026-06-03'),
(104, 'Rahul', 250.00, '2026-06-04');
CREATE TABLE InStoreOrders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    amount DECIMAL(10,2),
    order_date DATE
);

INSERT INTO InStoreOrders
VALUES
(201, 'Sneha', 550.00, '2026-06-01'),
(202, 'Priya', 400.00, '2026-06-03'),
(203, 'Karan', 700.00, '2026-06-05'),
(204, 'Rahul', 300.00, '2026-06-06');
select customer_name from Apporders union select customer_name from InstoreOrders;
select order_id,customer_name,amount,order_date from Apporders union all select order_id,customer_name,amount,order_date from InstoreOrders;
#union remove the duplicate names such as "rahul","priya" name remained only once whereas name appeaered two times in unionll