-- 8:43:30
-- Aggregate Functions
USE MyDatabase
SELECT 
	customer_id,
	COUNT(*) AS total_no_orders,
	SUM(sales) AS total_sales,
	AVG(sales) AS avg_sales,
	MAX(sales) AS highest_sales,
	MIN(sales) AS lowest_sales
FROM orders
GROUP BY customer_id

-- Window / Analytical Functions Basics
/* 
   Window Vs Group by
   Window - Returns a results for each row
	-- Aggregate Functions - COUNT, SUM, AVG, MIN, MAX
	-- Rank Functions - ROW_NUMBER, RANK, DENSE_RANK, CUME_DIST, PERCENT_RANK, NTILE
	-- Value / analytics Function - LEAD, LAG, FIRST_VALUE, LAST_VALUE
   Group by - Returns a single row for each group
	-- Aggregate Functions - COUNT, SUM, AVG, MIN, MAX
*/
-- Find the total Sales For Each product
-- provide details - orders_id, order_date
USE SalesDB
-- We Can't using Normal Aggregate Function
SELECT
	ProductID,
	OrderId,
	SUM(Sales)
FROM Sales.Orders
GROUP BY ProductID, OrderID, OrderDate

-- Using Window Function
SELECT
	ProductID,
	OrderId,
	OrderDate,
	SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSales
FROM Sales.Orders
