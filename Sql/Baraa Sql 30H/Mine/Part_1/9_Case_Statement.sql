-- CASE STATEMENT -Rule(Datatype Must Be Same)
-- Generate Report in Sales with Category (HIGH <50 | MEDIUM 50 <> 20 | LOW  >=20)

USE SalesDB;

SELECT
	t.Category,
	SUM(t.Sales) AS TotalSales
FROM
(
	SELECT 
		OrderID,
		Sales,
		CASE 
			WHEN Sales > 50 THEN 'HIGH'
			WHEN Sales > 20 THEN 'MEDIUM'
			ELSE 'LOW'
		END AS Category
	FROM Sales.Orders
) t
GROUP BY t.Category
ORDER BY TotalSales DESC


SELECT 
	EmployeeID,
	FirstName,
	LastName,
	CASE 
		WHEN Gender = 'F' THEN 'FEMALE'
		WHEN Gender = 'M' THEN 'MALE'
		ELSE 'Not Available'
	END AS Gender
FROM Sales.Employees

-- Full Format
SELECT 
	CustomerID,
	FirstName,
	LastName,
	Country,
	CASE 
		WHEN Country = 'Germany' THEN 'DE'
		WHEN Country = 'USA' THEN 'US'
		ELSE 'Not Available'
	END AS CountryAbbr
FROM Sales.Customers

-- Quick Format
SELECT 
	CustomerID,
	FirstName,
	LastName,
	Country,
	CASE Country
		WHEN 'Germany' THEN 'DE'
		WHEN 'USA' THEN 'US'
		ELSE 'Not Available'
	END AS CountryAbbr
FROM Sales.Customers


-- Handle NULLS

-- Find Average scores of customers and treated NULLS as 0
SELECT 
	CustomerID,
	FirstName,
	LastName,
	Score,
	CASE 
		WHEN Score IS NULL THEN 0
		ELSE Score
	END As ActualScore,
	AVG(Score) OVER() AverageScore,
	AVG(
		CASE 
			WHEN Score IS NULL THEN 0
			ELSE Score
		END) 
		OVER() AverageScore2
FROM Sales.Customers

-- Count How many times each Customer has made order with sales greater than 30
SELECT
	CustomerID,
	count(
		CASE 
			WHEN Sales > 30 THEN Sales
			END
	) AS TotalHighOrderPlaced,
	COUNT(*) AS TotalOrderPlaced
FROM Sales.Orders
GROUP BY CustomerID