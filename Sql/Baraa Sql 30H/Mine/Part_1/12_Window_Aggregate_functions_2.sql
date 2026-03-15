-- 9:47:00
USE SalesDB;

-- ***** Count *****
-- Find total no of orders
-- Additionally provide OrderID, OrderDate, ProductID
-- For Each Customer
SELECT
	OrderID,
	OrderDate,
	ProductID,
	CustomerID,
	COUNT(Sales) OVER() AS TotalOrders,
	COUNT(Sales) OVER(PARTITION BY CustomerID) AS OrderByCustomer
FROM Sales.Orders

-- Find total no of customer
-- Additionally provide Customer Details
-- find total no of score for all customer

SELECT
	*,
	COUNT(*) OVER() AS TotalCustomer,
	COUNT(1) OVER() AS TotalCustomer,
	COUNT(Score) OVER() AS TotalScore
FROM Sales.Customers 


-- Check wheather the table 'Order' contains any duplicate rows
SELECT
	OrderID,
	COUNT(OrderID) OVER(PARTITION BY OrderID) AS CheckPK
FROM Sales.Orders 

SELECT 
	DISTINCT OrderID,
	CheckPK AS total

FROM (
	SELECT
		OrderID,
		COUNT(OrderID) OVER(PARTITION BY OrderID) AS CheckPK
	FROM Sales.OrdersArchive 
)t WHERE t.CheckPK > 1


-- ***** SUM *****
-- Find total sales across all orders and totalSales for each product + OrderID, OrderDate
SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER() AS TotalSales,
	SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSalesBYProduct
FROM Sales.Orders;

-- Find the percentage contribution of each product's sale to the total sales
SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	SUM(Sales) OVER() AS TotalSales,
	CAST(Sales AS float) / SUM(Sales) OVER()  * 100
FROM Sales.Orders;

-- ***** AVG *****
-- Find avg sales across all orders and avg sales for each product + OrderID, OrderDate
SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(Sales) OVER() AS AVGSales,
	AVG(Sales) OVER(PARTITION BY ProductID) AS AvgSalesBYProduct
FROM Sales.Orders;

-- Find avg scores of Customers
SELECT
	CustomerId,
	Score,
	FirstName,
	LastName,
	AVG(Score) OVER() AS AVGScores1,
	AVG(COALESCE(Score, 0)) OVER() AS AVGScores2
FROM Sales.Customers;

-- Find all orders where sales are higher than avg sales accross all orders
SELECT
*
FROM (
	SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(Sales) OVER() AS AVGSales
FROM Sales.Orders
) t
WHERE AVGSales < Sales;

-- ***** MIN/MAX *****
-- Find the highest & lowest sales across all orders
-- and the highest & lowest sales for each product
-- +provide OrderID, OrderDate
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	MAX(Sales) OVER() AS MaxSales,
	MIN(Sales) OVER() AS MINSales,
	MAX(Sales) OVER(PARTITION BY ProductID) AS MaxSalesByProduct,
	MIN(Sales) OVER(PARTITION BY ProductID) AS MINSalesByProduct
FROM Sales.Orders

-- Show the employees who have max salary
SELECT
	*
FROM(
	SELECT
	*,
	MAX(Salary) OVER() AS MaxSalary
	FROM Sales.Employees
)t WHERE MaxSalary = Salary;

-- Calculation the deviation of each sale from both the min & max sales amounts.
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	MAX(Sales) OVER() AS MaxSales,
	MIN(Sales) OVER() AS MINSales,
	MAX(Sales) OVER() - Sales DeviationFromMax,
	Sales - MIN(Sales) OVER() DeviationFromMin
FROM Sales.Orders


-- Running & Rolling Total
-- Calculate moving average(Running avg) of sales for each product over time
-- Calculate moving average(Running avg) of sales for each product over time including only next order
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(Sales) OVER(PARTITION BY ProductID ) AvgByProduct,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate) MovingAverage,
	AVG(Sales) OVER(PARTITION BY ProductID ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) RollingAverage
FROM Sales.Orders












