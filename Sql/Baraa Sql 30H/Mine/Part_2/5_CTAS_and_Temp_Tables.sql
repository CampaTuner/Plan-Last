USE SalesDB
-- ==============================
-- Permanent Table vs Temp Table
-- ==============================

-- Permanent Table:
-- Stays stored in database until manually dropped.

-- Temp Table:
-- Exists only for current session, auto deleted after disconnect.

-------------------------------------------------
-- CREATE + INSERT (Normal Permanent Table)
-------------------------------------------------
CREATE TABLE tableName
(
    ID INT,
    Name VARCHAR(50)
)

-- Insert one row manually
INSERT INTO tableName
VALUES (1, 'Frank')


-------------------------------------------------
-- CTAS (Create Table As Select)
-------------------------------------------------

-- If table already exists, drop it first
IF OBJECT_ID('Sales.MonthlyOrders', 'U') IS NOT NULL
    DROP TABLE Sales.MonthlyOrders
GO

-- Create new table directly from SELECT result
SELECT
    DATENAME(MONTH, OrderDate) AS OrderMonth,
    COUNT(OrderID) AS TotalOrders
INTO Sales.MonthlyOrders
FROM Sales.Orders
GROUP BY DATENAME(MONTH, OrderDate)

-- View data
SELECT * FROM Sales.MonthlyOrders


-------------------------------------------------
-- Temporary Table Example
-------------------------------------------------

-- Creates temp table (only for current session)
SELECT
    DATENAME(MONTH, OrderDate) AS OrderMonth,
    COUNT(OrderID) AS TotalOrders
INTO #MonthlyOrders2
FROM Sales.Orders
GROUP BY DATENAME(MONTH, OrderDate)

-- View temp table
SELECT * FROM #MonthlyOrders2

-- Delete rows where TotalOrders = 2
DELETE FROM #MonthlyOrders2
WHERE TotalOrders = 2


-- 1) Subquery = small helper query inside another query (one-time use)
-- 2) CTE = advanced + cleaner named subquery for better readability
-- 3) View = permanent saved CTE logic for reuse later (virtual table)
-- 4) CTAS (SQL Server: SELECT INTO) = create a real table from query result
-- 5) Temp Table = CTAS but temporary, exists only for current session