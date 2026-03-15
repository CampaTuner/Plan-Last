-- Practice Day1 (15 March)


-- 1393. Capital Gain/Loss
Create Table #Stocks (stock_name varchar(15), operation varchar(4) check (operation in ('Sell', 'Buy')) , operation_day int, price int)
Truncate table #Stocks
insert into #Stocks (stock_name, operation, operation_day, price) values ('Leetcode', 'Buy', '1', '1000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Buy', '2', '10')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Leetcode', 'Sell', '5', '9000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Handbags', 'Buy', '17', '30000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Sell', '3', '1010')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Buy', '4', '1000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Sell', '5', '500')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Buy', '6', '1000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Handbags', 'Sell', '29', '7000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Sell', '10', '10000')

SELECT 
	stock_name,
	SUM(CASE WHEN operation = 'Buy' THEN -price ELSE price END) AS capital_gain_loss
FROM #Stocks
GROUP BY stock_name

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
	customer_id
FROM #Customer
GROUP BY customer_id 
HAVING COUNT(DISTINCT product_key) = (SELECT COUNT(DISTINCT product_key) FROM #Product)


-- 184. Department Highest Salary
Create table #Employee (id int, name varchar(255), salary int, departmentId int)
Create table #Department (id int, name varchar(255))
Truncate table #Employee
insert into #Employee (id, name, salary, departmentId) values ('1', 'Joe', '70000', '1')
insert into #Employee (id, name, salary, departmentId) values ('2', 'Jim', '90000', '1')
insert into #Employee (id, name, salary, departmentId) values ('3', 'Henry', '80000', '2')
insert into #Employee (id, name, salary, departmentId) values ('4', 'Sam', '60000', '2')
insert into #Employee (id, name, salary, departmentId) values ('5', 'Max', '90000', '1')
Truncate table #Department
insert into #Department (id, name) values ('1', 'IT')
insert into #Department (id, name) values ('2', 'Sales')

SELECT
	t.Employee,
	t.Department,
	t.Salary
FROM (
	SELECT
		e.name AS Employee ,
		d.name AS Department,
		e.salary AS Salary ,
		RANK() OVER(PARTITION BY d.name ORDER BY salary DESC) AS rn
	FROM #Employee AS e
	LEFT JOIN #Department AS d
	ON e.departmentId = d.id
)t
WHERE t.rn = 1


-- 1070. Product Sales Analysis III
Create table #Sales (sale_id int, product_id int, year int, quantity int, price int)
Truncate table #Sales
insert into #Sales (sale_id, product_id, year, quantity, price) values ('1', '100', '2008', '10', '5000')
insert into #Sales (sale_id, product_id, year, quantity, price) values ('2', '100', '2009', '12', '5000')
insert into #Sales (sale_id, product_id, year, quantity, price) values ('7', '200', '2011', '15', '9000')

SELECT
	product_id,
	year AS first_year,
	quantity,
	price
FROM (
	SELECT
		product_id,
		quantity,
		year,
		price,
		RANK() OVER(PARTITION BY product_id ORDER BY year) AS rn
	FROM #Sales
)t
WHERE rn = 1
