USE leetcode
-- DAY1
-- 196. Delete Duplicate Emails 
CREATE TABLE Person (
    id INT,
    email VARCHAR(100)
);

INSERT INTO Person (id, email) VALUES
(1, 'john@example.com'),
(2, 'bob@example.com'),
(3, 'john@example.com');


DELETE 
FROM Person
WHERE id IN (SELECT
	t.id
FROM (
	SELECT 
		id,
		COUNT(email) OVER(PARTITION BY email ORDER BY id) AS [count]
	FROM Person
)t WHERE t.count > 1)

-- ------------------------------------------------------------------------------------------------------
-- 197. Rising Temperature
CREATE TABLE Weather (
    id INT,
    recordDate DATE,
    temperature INT
);

INSERT INTO Weather (id, recordDate, temperature) VALUES
(1, '2000-12-14', 3),
(2, '2000-12-16', 5),
(1, '2015-01-01', 10),
(2, '2015-01-02', 25),
(3, '2015-01-03', 20),
(4, '2015-01-04', 30);
TRUNCATE TABLE Weather

SELECT
	t.id AS ID
FROM(
	SELECT
		*,
		LAG(recordDate) OVER(ORDER BY recordDate) LastDate,
		LAG(temperature) OVER(ORDER BY recordDate) LastTemparature
	FROM Weather
)t
WHERE t.temperature > t.LastTemparature AND 
	  DATEDIFF(DAY, t.LastDate, t.recordDate) = 1

-- ------------------------------------------------------------------------------------------------------
-- 511. Game Play Analysis I
Create table Activity (player_id int, device_id int, event_date date, games_played int)
Truncate table Activity
insert into Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-03-01', '5')
insert into Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-05-02', '6')
insert into Activity (player_id, device_id, event_date, games_played) values ('2', '3', '2017-06-25', '1')
insert into Activity (player_id, device_id, event_date, games_played) values ('3', '1', '2016-03-02', '0')
insert into Activity (player_id, device_id, event_date, games_played) values ('3', '4', '2018-07-03', '5')

SELECT
	t.player_id,
	t.event_date AS first_login
FROM (
	SELECT 
		* ,
		ROW_NUMBER() OVER(PARTITION BY player_id ORDER BY event_date) AS [row_number]
	FROM Activity
)t
WHERE t.row_number = 1

-- ------------------------------------------------------------------------------------------------------
-- 586. Customer Placing the Largest Number of Orders
Create table orders (order_number int, customer_number int)
Truncate table orders
insert into orders (order_number, customer_number) values ('1', '1')
insert into orders (order_number, customer_number) values ('2', '2')
insert into orders (order_number, customer_number) values ('3', '3')
insert into orders (order_number, customer_number) values ('4', '3')

SELECT TOP 1
	customer_number
FROM orders
GROUP BY customer_number
ORDER BY COUNT(order_number) DESC



