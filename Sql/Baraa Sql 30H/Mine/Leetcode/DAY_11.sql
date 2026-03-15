-- 626. Exchange Seats
Create table #Seat (id int, student varchar(255)) 

Truncate table #Seat

insert into #Seat (id, student) values ('1', 'Abbot')
insert into #Seat (id, student) values ('2', 'Doris')
insert into #Seat (id, student) values ('3', 'Emerson')
insert into #Seat (id, student) values ('4', 'Green')
insert into #Seat (id, student) values ('5', 'Jeames')

SELECT
	id,
	CASE 
		WHEN id%2 != 0 AND LEAD(student, 1) OVER(ORDER BY id) IS NOT NULL THEN LEAD(student, 1) OVER(ORDER BY id)
		WHEN id%2 = 0 THEN LAG(student, 1) OVER(ORDER BY id)
		ELSE student
	END AS student
FROM #Seat


-- 1045. Customers Who Bought All Products
Create table #Customer (customer_id int, product_key int)
Create table #Product (product_key int)
Truncate table #Customer
insert into #Customer (customer_id, product_key) values ('1', '5')
insert into #Customer (customer_id, product_key) values ('2', '6')
insert into #Customer (customer_id, product_key) values ('3', '5')
insert into #Customer (customer_id, product_key) values ('3', '6')
insert into #Customer (customer_id, product_key) values ('1', '6')
Truncate table #Product
insert into #Product (product_key) values ('5')
insert into #Product (product_key) values ('6')

SELECT
	t.customer_id
FROM (
	SELECT
		customer_id,
		COUNT(DISTINCT product_key) AS tp
	FROM #Customer
	GROUP BY customer_id
)t
WHERE t.tp = (SELECT COUNT(*) FROM #Product)


-- 1070. Product Sales Analysis III
Create table #Sales (sale_id int, product_id int, year int, quantity int, price int)
Truncate table #Sales
insert into #Sales (sale_id, product_id, year, quantity, price) values ('1', '100', '2008', '10', '5000')
insert into #Sales (sale_id, product_id, year, quantity, price) values ('2', '100', '2009', '12', '5000')
insert into #Sales (sale_id, product_id, year, quantity, price) values ('7', '200', '2011', '15', '9000')

SELECT
	t.product_id,
	t.year AS first_year,
	t.quantity,
	t.price
FROM ( 
	SELECT
		*,
		RANK() OVER(PARTITION BY product_id ORDER BY year ASC) AS rn
	FROM #Sales
	)t
WHERE t.rn = 1
ORDER BY t.product_id




