-- Syntax Of Window Function
/*	
	_________ ___________________________________________________
	| Win Fn | [Partition Clause] [Order Clause] [Frame Clause] |
	--------- ------------------- Over Clause -------------------
*/
USE SalesDB
-- Partition Clause
-- Find the total sales across all orders + orderId, orderDate
SELECT 
	OrderID,
	OrderDate,
	SUM(Sales) OVER() AS TotalSales
FROM Sales.Orders
-- Find the total sales for each product all orders + orderId, orderDate
SELECT 
	OrderID,
	OrderDate,
	ProductId,
	SUM(Sales) OVER(PARTITION BY ProductId) AS TotalSales
FROM Sales.Orders
-- Find the total sales across all orders & Find the total sales for each product + orderId, orderDate
SELECT 
	OrderID,
	OrderDate,
	ProductId,
	SUM(Sales) OVER() AS TotalSales,
	SUM(Sales) OVER(PARTITION BY ProductId) AS TotalSalesByProduct
FROM Sales.Orders
-- Find the total sales for each combination of product and order status
SELECT
	OrderID,
	OrderDate,
	ProductId,
	OrderStatus,
	Sales,
	SUM(Sales) OVER() AS TotalSales,
	SUM(Sales) OVER(PARTITION BY ProductId) AS TotalSalesByProduct,
	SUM(Sales) OVER(PARTITION BY ProductId, orderStatus) AS TotalSalesByProductAndStatus
FROM Sales.Orders

-- Order Clause
/*
	Rank each order based on their sales
	from highest to lowest
	provide details - OrderId & orderDate
*/
SELECT
	OrderID,
	OrderDate,
	Sales,
	DENSE_RANK() OVER(ORDER BY Sales DESC) RankSales
FROM Sales.Orders


-- Frame Clause
SELECT
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(Sales) OVER( PARTITION BY OrderStatus ) AS totalSales, -- No Hidden Frame
	SUM(Sales) OVER( PARTITION BY OrderStatus ORDER BY Sales ) AS totalSales0, -- (DEFAULT): ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
	SUM(Sales) OVER( PARTITION BY OrderStatus ORDER BY Sales ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING ) AS totalSales1,
	SUM(Sales) OVER( PARTITION BY OrderStatus ORDER BY Sales ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING ) AS totalSales2,
	SUM(Sales) OVER( PARTITION BY OrderStatus ORDER BY Sales ROWS BETWEEN 2 PRECEDING AND UNBOUNDED FOLLOWING ) AS totalSales3
FROM Sales.Orders

-- Window Function 4X Rule
-- 1. Nested Window Fn is not allowed
-- 2. Window Fn is alowed only with SELECT and WHERE clause

-- 3. First Execute WHERE then WINDOW fn
SELECT
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(Sales) OVER( PARTITION BY OrderStatus ) AS totalSales
FROM Sales.Orders
WHERE ProductID IN (101, 102) -- First Execute Where Then Window

-- 4. Win Fn can be used together with GROUP BY only for 'Same Column'
-- Rank Customers based on their total sales
SELECT
	CustomerID,
	Sales,
	SUM(Sales) OVER(PARTITION BY CustomerId) AS totalSales
FROM Sales.Orders

SELECT
    CustomerID,
    SUM(Sales) AS totalSales,
	RANK() OVER (ORDER BY SUM(Sales) DESC ) AS SalesRank
FROM Sales.Orders
GROUP BY CustomerID;



