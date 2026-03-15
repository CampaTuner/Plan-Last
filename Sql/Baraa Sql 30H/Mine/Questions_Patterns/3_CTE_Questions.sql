--USE SalesDB
-- Q1. Using a standalone CTE, find total sales per customer. Display CustomerID and TotalSales.
	WITH CTE_Total_Sales AS
	(
		SELECT
			CustomerID,
			SUM(Sales) AS TotalSales
		FROM Sales.Orders
		GROUP BY CustomerID
	)
-- Q2. Using a standalone CTE, calculate average order value per customer. Display CustomerID and AvgOrderValue.
	, CTE_Average_Order AS
	(
		SELECT
			CustomerID,
			AVG(Sales) AS AvgOrder
		FROM Sales.Orders
		GROUP BY CustomerID
	)
-- Q3. Using a standalone CTE, find the latest order date for each customer. Display CustomerID and LastOrderDate.
	, CTE_Last_Order AS
	(
		SELECT	
			CustomerID,
			MAX(OrderDate) AS LastOrderDate
		FROM Sales.Orders
		GROUP BY CustomerID
	)
-- Q4. Using a nested CTE, rank customers based on their total sales from highest to lowest.
	, CTE_Rank_Customer AS
	(
		SELECT
			CustomerID,
			RANK() OVER(ORDER BY TotalSales DESC) AS RankCustomer
		FROM CTE_Total_Sales AS cts
	)
-- Q5. Using a nested CTE, categorize customers into HIGH, MEDIUM, LOW segments based on total sales.
	, CTE_Rank_Segment AS
	(
		SELECT
			CustomerID,
			CASE WHEN TotalSales >= 100 THEN 'HIGH'
				 WHEN TotalSales >= 90 THEN 'MEDIUM'
				 ELSE 'LOW'
			END AS CustomerSegment
		FROM CTE_Total_Sales
	)
-- Q6. Using a nested CTE, find the top 3 customers by total sales.
	, CTE_Top3_Customer AS
	(
		SELECT TOP 3
			CustomerID,
			TotalSales,
			RANK() OVER(ORDER BY TotalSales DESC) AS RankCustomer
		FROM CTE_Total_Sales
		ORDER BY TotalSales DESC
	)

	SELECT
		c.CustomerID,
		CONCAT(c.FirstName, ' ', c.LastName) AS FullName,
		cts.TotalSales,
		cao.AvgOrder,
		clo.LastOrderDate,
		crc.RankCustomer,
		crs.CustomerSegment
	FROM Sales.Customers AS c
	LEFT JOIN CTE_Total_Sales AS cts
	ON c.CustomerID = cts.CustomerID
	LEFT JOIN CTE_Average_Order AS cao
	ON c.CustomerID = cao.CustomerID
	LEFT JOIN CTE_Last_Order AS clo
	ON c.CustomerID = clo.CustomerID
	LEFT JOIN CTE_Rank_Customer AS crc
	ON c.CustomerID = crc.CustomerID
	LEFT JOIN CTE_Rank_Segment AS crs
	ON c.CustomerID = crs.CustomerID
	RIGHT JOIN CTE_Top3_Customer AS ctc
	ON c.CustomerID = ctc.CustomerID


-- Q7. Using a recursive CTE, generate a sequence of numbers from 1 to 20.
	
	DECLARE @num AS INT = 20;
	WITH CTE_Sequence AS
	(
		SELECT 1 AS [Count] -- Anchor Query
		UNION ALL
		SELECT				-- Recursive Query
			[Count] + 1
		FROM CTE_Sequence
		WHERE [Count] < @num
	)

	SELECT * FROM CTE_Sequence OPTION (MAXRECURSION 100)

-- Q8. Using a recursive CTE, generate a sequence of dates from today to the next 30 days.
	DECLARE @max_days INT = 30;

	WITH CTE_Gen_Next30 AS
	(
		SELECT CAST(GETDATE() AS DATE) AS Dates

		UNION ALL

		SELECT 
			DATEADD(DAY, 1, Dates)
		FROM CTE_Gen_Next30
		WHERE Dates < DATEADD(DAY, @max_days, CAST(GETDATE() AS DATE))
	)
	SELECT 
		FORMAT(Dates, 'dd-MMM-yyyy') AS Dates
	FROM CTE_Gen_Next30
	OPTION (MAXRECURSION 100);
-- Q9. Using a recursive CTE, display employee hierarchy with levels starting from top-level managers.
	
	WITH CTE_Emp_Hierarchy AS
	(
		SELECT 
			EmployeeID,
			CONCAT(FirstName, ' ', LastName) AS FullName,
			Department,
			ManagerID,
			1 AS Level
		FROM Sales.Employees
		WHERE ManagerID IS NULL

		UNION ALL

		SELECT
			e.EmployeeID,
			CONCAT(e.FirstName, ' ', e.LastName) AS FullName,
			e.Department,
			e.ManagerID,
			ceh.Level + 1
		FROM Sales.Employees e
		INNER JOIN CTE_Emp_Hierarchy ceh
			ON e.ManagerID = ceh.EmployeeID
	)

	SELECT * FROM CTE_Emp_Hierarchy
-- ============================================================
-- ✅ Nested + Recursive CTE Practice Questions (SalesDB)
-- ============================================================

-- Q1. Write a recursive CTE to display the employee hierarchy showing Employee Name, Manager Name, and Level.

-- Q2. Using a recursive CTE, find the total team size under each manager (direct + indirect employees).

-- Q3. Write a nested CTE to calculate total sales done by each employee, then find the employee with the highest sales.

-- Q4. Write a nested CTE to calculate total spending per customer, then display only customers who spent more than the average.

-- Q5. Write a CTE to calculate total revenue per product category, then rank categories using a window function.

-- Q6. Combine recursive CTE + nested CTE to show employee hierarchy along with total orders completed by each employee.

-- ============================================================
-- 🔥 Extra Interview Challenge Questions
-- ============================================================

-- Q7. Write a recursive CTE to show employees only up to Level 2 (CEO + Managers + Direct Employees).

-- Q8. Using a recursive CTE, find the full reporting chain of employee 'Carol Baker' up to the top manager.

-- Q9. Write a nested CTE to find products that have sales greater than the average sales of all products.

-- Q10. Write a CTE to find customers who have placed zero orders.

