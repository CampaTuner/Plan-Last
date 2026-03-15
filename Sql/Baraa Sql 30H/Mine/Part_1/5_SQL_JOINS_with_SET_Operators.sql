
USE SalesDB;

-- Join Tables (SET Ops) - Join all results of multiple queries	into a single result set.

-- UNION - Returns all distinct(No duplicates) rows from both queries
SELECT 
	CustomerID AS ID,
	FirstName AS First_Name,
	LastName AS Last_Name
FROM Sales.Customers
UNION
SELECT 
	EmployeeID,
	FirstName,
	LastName
FROM Sales.Employees

-- UNION ALL - Returns all rows from both queries, including duplicates
SELECT 
	CustomerID AS ID,
	FirstName AS First_Name,
	LastName AS Last_Name
FROM Sales.Customers
UNION ALL
SELECT 
	EmployeeID,
	FirstName,
	LastName
FROM Sales.Employees

-- EXCEPT - Returns all rows from 1st query that are not found in 2nd query
SELECT 
	CustomerID AS ID,
	FirstName AS First_Name,
	LastName AS Last_Name
FROM Sales.Customers
EXCEPT
SELECT 
	EmployeeID,
	FirstName,
	LastName
FROM Sales.Employees

-- INTERSECT - Returns only the rows that are common in both queries
SELECT 
	CustomerID AS ID,
	FirstName AS First_Name,
	LastName AS Last_Name
FROM Sales.Customers
INTERSECT
SELECT 
	EmployeeID,
	FirstName,
	LastName
FROM Sales.Employees

/*
	REAL USE CASE -. Orders are stored in separate tables (Orders and OrdersArchive)
	Combine all orders into one report without duplicates. 
*/

SELECT 
	'Orders' AS [Source Table],
	OrderID,
	  [ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM Sales.Orders
UNION ALL
SELECT 
	'OrdersArchive' AS [Source Table],
	OrderID,
	  [ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM Sales.OrdersArchive
ORDER BY OrderID;


-- EXCEPT USE CASES - DELTA DETECTION
/*
	Identifying  the differences or changes (delta)
	between two batches of data
*/
-- DATA COMPLETENESS CHECK