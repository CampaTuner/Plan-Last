USE SalesDB
-- CTE - Common Table Expression
/*
	Temporary, named result set (virtual table),
	that can be used multiple times within your query
	to simplify and organize complex query
*/
-- TYPES - None-Recursive CTE, Recursive CTE
--               / \
--  Standalone CTE   Nested CTE

-- --------------------------------------------------------------------------------------------------------------

-- Standeredlone CTE - Defined and uses idependently | Doesn't rely on other CTEs or queries
-- Nested CTE - CTE inside another CTE | it can't run independently cz it use another CTE

WITH CTE_Total_sales AS -- TASK1: Find the total Sales Per Customer ( with Standalone CTE )
(
SELECT
	CustomerID,
	SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID
-- ORDER BY CustomerID Not Allowed | ORDER BY is allowed inside a CTE only when you use TOP
)
, CTE_Last_Order AS -- TASK2: Find last order date per customer ( with Multiple Standalone CTE )
(
SELECT
	CustomerID,
	MAX(OrderDate) AS LastOrder
FROM Sales.Orders
GROUP BY CustomerID
) 
, CTE_Customer_Rank AS -- TASK3: Rank Customers based on Total Sales Per Customer ( with Nested CTE )
(
	SELECT
		CustomerID,
		TotalSales,
		RANK() OVER(ORDER BY TotalSales  DESC) AS CustomerRank
	FROM CTE_Total_sales
)
, CTE_Customer_Segments AS -- TASK4: Segment customers based on their total sales ( with Nested CTE )
(
	SELECT
		CustomerID,
		CASE WHEN TotalSales > 100 THEN 'HIGH'
			 WHEN TotalSales > 80 THEN 'MEDIUM'
			 ELSE 'LOW'
		END AS CustomerSegments
	FROM CTE_Total_sales
)
-- Main Query
SELECT 
	c.CustomerID,
	c.FirstName,
	c.LastName,
	cts.TotalSales,
	clo.LastOrder,
	ccr.CustomerRank,
	ccs.CustomerSegments
FROM Sales.Customers AS c
LEFT JOIN CTE_Total_sales AS cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order AS clo
ON clo.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Rank AS ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Segments AS ccs
ON ccs.CustomerID = c.CustomerID
ORDER BY ccr.CustomerRank ASC -- you can



-- Recursive CTE - Self-refencing query that repeatedly processes data until a specific condition is met

-- TASK: Generate a squence of number from 1 to 20
WITH CTE_Series AS
(
	SELECT	-- Anchor Query
	1 AS MyNumber  

	UNION ALL

	SELECT	-- Recursive Query
	MyNumber + 1
	FROM CTE_Series
	WHERE MyNumber < 1000
)

SELECT 
	* 
FROM CTE_Series
OPTION (MAXRECURSION 10000)

-- TASK2 : Show the employee hierarchy by displeying each employee's level with in the organization

WITH CTE_Emp_Hierarchy AS
(
	SELECT
		EmployeeID,
		FirstName,
		LastName,
		ManagerID,
		1 AS Level
	FROM Sales.Employees
	WHERE ManagerID IS NULL
	UNION ALL
	SELECT
		e.EmployeeID,
		e.FirstName,
		e.LastName,
		e.ManagerID,
		Level + 1
	FROM Sales.Employees e
	INNER JOIN CTE_Emp_Hierarchy AS ceh
	ON e.ManagerID = ceh.EmployeeID
)

SELECT
	*
FROM CTE_Emp_Hierarchy
/*
		Recursive CTE does NOT re-use the entire accumulated CTE every time.

		It only uses:
			✅ The rows returned in the previous iteration
			Not the full CTE result.
*/










