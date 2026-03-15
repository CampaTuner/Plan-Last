-- DAY13

-- 1158. Market Analysis I
Create table  #Users (user_id int, join_date date, favorite_brand varchar(10))
Create table  #Orders (order_id int, order_date date, item_id int, buyer_id int, seller_id int)
Create table  #Items (item_id int, item_brand varchar(10))
Truncate table #Users
insert into #Users (user_id, join_date, favorite_brand) values ('1', '2018-01-01', 'Lenovo')
insert into #Users (user_id, join_date, favorite_brand) values ('2', '2019-02-05', 'Samsung')
insert into #Users (user_id, join_date, favorite_brand) values ('3', '2019-03-10', 'LG')
Truncate table #Orders
insert into #Orders (order_id, order_date, item_id, buyer_id, seller_id) values ('1', '2019-08-01', '4', '1', '2')
insert into #Orders (order_id, order_date, item_id, buyer_id, seller_id) values ('2', '2018-08-02', '2', '1', '3')

SELECT
	U.user_id AS buyer_id,
	U.join_date,
	COUNT(O.order_id) AS orders_in_2019
FROM #Users AS U
LEFT JOIN #Orders AS O
ON U.user_id = O.buyer_id 
	AND YEAR( O.order_date) = '2019' 
GROUP BY U.user_id, U.join_date



-- 1164. Product Price at a Given Date
Create table #Products (product_id int, new_price int, change_date date)
Truncate table #Products
insert into #Products (product_id, new_price, change_date) values ('1', '20', '2019-08-14')
insert into #Products (product_id, new_price, change_date) values ('2', '50', '2019-08-14')
insert into #Products (product_id, new_price, change_date) values ('1', '30', '2019-08-15')
insert into #Products (product_id, new_price, change_date) values ('1', '35', '2019-08-16')
insert into #Products (product_id, new_price, change_date) values ('2', '65', '2019-08-17')
insert into #Products (product_id, new_price, change_date) values ('3', '20', '2019-08-18')


WITH CTE AS(
	SELECT
		product_id,
		'' AS date
	FROM #Products
	WHERE product_id NOT IN (SELECT product_id FROM #Products WHERE change_date <= '2019-08-16')
	UNION ALL
	SELECT
		product_id,
		MAX(change_date)
	FROM #Products
	WHERE change_date <= '2019-08-16'
	GROUP BY product_id
)
SELECT 
	DISTINCT
	c.product_id,
	COALESCE(p.new_price, 10) AS price 

FROM CTE AS c
LEFT JOIN #Products AS p
ON p.product_id = c.product_id
	AND c.date = p.change_date



-- 1341. Movie Rating
Create table #Movies (movie_id int, title varchar(30))
Create table #Users (user_id int, name varchar(30))
Create table #MovieRating (movie_id int, user_id int, rating int, created_at date)
Truncate table #Movies
insert into #Movies (movie_id, title) values ('1', 'Avengers')
insert into #Movies (movie_id, title) values ('2', 'Frozen 2')
insert into #Movies (movie_id, title) values ('3', 'Joker')
Truncate table #Users
insert into #Users (user_id, name) values ('1', 'Daniel')
insert into #Users (user_id, name) values ('2', 'Monica')
insert into #Users (user_id, name) values ('3', 'Maria')
insert into #Users (user_id, name) values ('4', 'James')
Truncate table #MovieRating
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('1', '1', '3', '2020-01-12')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('1', '2', '4', '2020-02-11')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('1', '3', '2', '2020-02-12')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('1', '4', '1', '2020-01-01')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('2', '1', '5', '2020-02-17')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('2', '2', '2', '2020-02-01')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('2', '3', '2', '2020-03-01')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('3', '1', '3', '2020-02-22')
insert into #MovieRating (movie_id, user_id, rating, created_at) values ('3', '2', '4', '2020-02-25')

SELECT
	A.result
FROM (
	SELECT TOP 1
		u.name AS result
	FROM #MovieRating AS mr
	LEFT JOIN #Movies AS m
	ON mr.movie_id = m.movie_id
	LEFT JOIN #Users AS u
	ON mr.user_id = u.user_id
	GROUP BY u.name
	ORDER BY COUNT(m.movie_id) DESC,
			 name ASC,
			 LEN(name)
)A
UNION ALL
SELECT 
	B.result
FROM (
	SELECT TOP 1
		m.title AS result
	FROM #MovieRating AS mr
	LEFT JOIN #Movies AS m
	ON mr.movie_id = m.movie_id
	LEFT JOIN #Users AS u
	ON mr.user_id = u.user_id
	WHERE FORMAT(CAST(mr.created_at AS DATE), 'yy-MMMM') = '20-February'
	GROUP BY m.title
	ORDER BY AVG(CAST(mr.rating AS DECIMAL(10, 2))) DESC,
			 title ASC
)B