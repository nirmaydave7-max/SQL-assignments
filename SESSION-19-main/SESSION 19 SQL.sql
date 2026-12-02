CREATE TABLE Orders_Large (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),
    app_name VARCHAR(20)
);
INSERT INTO Orders_Large (order_id, user_id, order_date, order_amount, app_name)
WITH RECURSIVE numbers AS
(
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 10000
)
SELECT
    n AS order_id,
    FLOOR(1 + RAND() * 1000) AS user_id,
    DATE_ADD('2024-01-01', INTERVAL FLOOR(RAND() * 365) DAY) AS order_date,
    ROUND(100 + RAND() * 4900, 2) AS order_amount,
    ELT(
        FLOOR(1 + RAND() * 4),
        'Zomato',
        'Swiggy',
        'Flipkart',
        'Amazon'
    ) AS app_name
FROM numbers;
SET SESSION cte_max_recursion_depth = 10000;
SELECT COUNT(order_id) as total_orders from orders_large;
select*from orders_large where user_id=752;
create index user_index on orders_large(user_id);
select*from orders_large where user_id=752;
explain select*from orders_large where user_id=752;
#after creation of index the query required 0.16 seconds more to fetch data
CREATE TABLE Products_3(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
INSERT INTO Products_3
VALUES
(1, 'Wireless Mouse', 'Electronics', 599.00),
(2, 'Bluetooth Speaker', 'Electronics', 1499.00),
(3, 'Laptop Bag', 'Accessories', 899.00),
(4, 'Office Chair', 'Furniture', 4999.00),
(5, 'Gaming Keyboard', 'Electronics', 2499.00),
(6, 'Dining Table', 'Furniture', 9999.00),
(7, 'USB Cable', 'Accessories', 299.00),
(8, 'Monitor', 'Electronics', 8999.00),
(9, 'Bookshelf', 'Furniture', 3499.00),
(10, 'Phone Charger', 'Accessories', 699.00);
create index category_index on products_3(category);
select*from products_3 where category='electronics';
explain select*from orders_large where user_id=752;
#if this query remains slow after adding index then use fewer column names so that limited and important columns are only fetched rather than whole table


