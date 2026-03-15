-- 30x Performance Tips
USE SalesDB
/*
Always check the execution plan 
to confirm performance improvements
when to optimize ur query
*/

-- 1. Select only what u need
SELECT * FROM Sales.Customers
-- Good Practice
Select CustomerID, FirstName, LastName FROM Sales.Customers

-- 2. Avoid unnecessary DISTINCT & ORDER BY
-- Bad Practice
SELECT DISTINCT
	FirstName
FROM Sales.Customers
ORDER BY FirstName
-- Good Practice
SELECT FirstName
FROM Sales.Customers
ORDER BY FirstName
