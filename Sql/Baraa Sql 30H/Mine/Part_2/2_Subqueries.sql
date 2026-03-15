-- 12:58:04 
USE SalesDB

-- Subquerries (A Query inside another query)

-- +-------------------+---------- Result Type Wise --------------+-----------------------------------------+
-- |1. Scalar Subquery | Returns single value (1 row, 1 column)   | Used with =, >, < operators				|
-- |2. Row Subquery	   | Returns multiple row with single columns | Uses row comparison						|
-- |3. Table Subquery  | Returns multiple rows and columns        | Used with IN,ANY,ALL EXISTS, FROM clause|
-- +-------------------+------------------------------------------+-----------------------------------------+

-- 1. Scalar Subquery
SELECT AVG(Sales) FROM Sales.Orders

-- 2. Row Subquery
SELECT Sales FROM Sales.Orders

-- 3. Table Subquery
SELECT * FROM Sales.Orders


-- +----------------+-------- Location | Clause Wise -------------------------------+
-- | 1. SELECT		| Used to calculate derived / computed values				   	|
-- | 2. FROM		| Subquery acts as a temporary table						  	|
-- | 3. JOIN		| Subquery used as a joined table								|
-- | 4. WHERE		| Used for filtering conditions| (Comparison Op | Logical Op)	|
-- +----------------+---------------------------------------------------------------+

-- 2. with SELECT CALUSE
SELECT CustomerID, (SELECT ProductID FROM Sales.Products WHERE ProductID = 101) AS t FROM Sales.Orders

-- TASK: Show the productID, names, prices, and total number of orders
SELECT 
	ProductID,
	Product,
	Price,
	(SELECT COUNT(*) FROM Sales.Orders) AS totalOrders
FROM Sales.Products

-- ------------------------------------------------------------------------------------|
-- 2. with FROM CALUSE
SELECT * FROM (SELECT * FROM Sales.Orders) AS t

-- TASK: Find the products that have a price higher than the average price of all products
SELECT		-- MAIN QUERRY
	*
FROM (
	SELECT  -- SUB QUERRY
		*,
		Avg(Price) OVER() AS AvgPrice
	FROM Sales.Products
	) t
WHERE price > t.AvgPrice

-- TASK: Rank Customers based on their total amount of sales
SELECT	   -- MAIN QUERRY
	t.CustomerID,
	t.TotalSales,
	RANK() OVER(ORDER BY t.TotalSales DESC) [RankBySales]
FROM(
	SELECT -- SUB QUERRY
		OrderID,
		OrderDate,
		CustomerID,
		Sales,
		SUM(Sales) OVER (PARTITION BY CustomerID) AS [TotalSales]
	FROM Sales.Orders
	)t
GROUP BY t.TotalSales ,t.CustomerID
-- ------------------------------------------------------------------------------------|
-- 3. with JOIN CALUSE
-- TASK: Show all customer details and find the total orders for each customer

SELECT	   -- MAIN QUERRY
	c.*,
	o.OrderCount
FROM Sales.Customers AS c
LEFT JOIN 
	(
	SELECT -- SUB QUERRY
		CustomerID,
		COUNT(Sales) AS OrderCount
	FROM Sales.Orders
	GROUP BY CustomerID
	)
AS o
ON c.CustomerID = o.CustomerID

-- ------------------------------------------------------------------------------------|
-- 4. with WHERE CALUSE
-- TASK: Find the products that have a price higher than the average price of all products (Comparison Op)
SELECT
	ProductID,
	Price,
	(SELECT AVG(Price) FROM Sales.Products)
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products) -- with scaler

-- TASK: Show the details of orders made by customers in Germany (IN)
SELECT
	*
FROM Sales.Orders
WHERE CustomerID IN (
					SELECT 
						CustomerID
					FROM Sales.Customers
					WHERE Country = 'Germany'		-- With row querry
					) 
-- TASK: Show the details of orders made by customers who are not from Germany (NOT IN)
SELECT
	*
FROM Sales.Orders
WHERE CustomerID NOT IN (
					SELECT 
						CustomerID
					FROM Sales.Customers
					WHERE Country = 'Germany'
					)							  -- With row querry
-- TASK: Find female employees whose salaries are greater than any male employees (ANY)
SELECT
	*
FROM Sales.Employees
WHERE  Gender = 'F' AND Salary > ANY (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')

-- TASK: Find female employees whose salaries are greater than all male employees (ANY)
SELECT
	*
FROM Sales.Employees
WHERE  Gender = 'F' AND Salary > ALL (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')

-- ------------------------------------------------------------------------------------|

-- +---------------------------+-- Dependency Wise -------------+--------------------------------+
-- | 1. Non-Corelated Subquery | Inner query runs once			| Does not depend on outer query |
-- |---------------------------+--------------------------------+--------------------------------|
-- | 2. Corelated Subquery	   | Inner query runs for each row	| Depends on outer query values	 |
-- +---------------------------+--------------------------------+--------------------------------+

-- 1. Non-Corelated Subquery (A subquery that can run independently from the Main Query)



-- 2. Corelated Subquery (A subquery that relays on values from the Main Query)
-- TASK: Show all customer details and find total orders of each customer
SELECT
*,
(SELECT COUNT(*) FROM Sales.Orders AS o WHERE o.CustomerID = c.CustomerID) AS TotalSales
FROM Sales.Customers AS c

-- with EXISTS --Check a subquery returns any rows
-- TASK: Show the details of orders made by customers in Germany
SELECT
	*
FROM Sales.Orders AS s
WHERE EXISTS (
	SELECT 1 
	FROM Sales.Customers AS c 
	WHERE Country = 'Germany' 
	AND c.CustomerID = s.CustomerID
)
-- TASK: Show the details of orders made by customers not in Germany
SELECT
	*
FROM Sales.Orders AS s
WHERE NOT EXISTS (
	SELECT 1 
	FROM Sales.Customers AS c 
	WHERE Country = 'Germany' 
	AND c.CustomerID = s.CustomerID
)

/*
| Operator | What it checks                         |
| -------- | -------------------------------------- |
| `IN`     | Is the value in the list?              |
| `ANY`    | Is it true for `at least one` value?   |
| `ALL`    | Is it true for `every` value?          |
| `EXISTS` | Does `any row exist`?                  |
*/