USE SalesDB
-- Working inside SalesDB

-- ==============================================
-- VIEW = Virtual Table
-- ==============================================
-- View does NOT store data physically
-- It only stores the query logic
-- Always shows updated data from base tables

-------------------------------------------------
-- 3 Level DB Architecture
-------------------------------------------------
-- External/View Level   → User sees data (Views)
-- Logical/Conceptual    → Tables, Relations, Views, Indexes
-- Physical/Internal     → Actual storage on disk

-------------------------------------------------
-- VIEW Syntax
-------------------------------------------------
-- CREATE VIEW ViewName AS
-- (SELECT Query)

-------------------------------------------------
-- TASK 1: Monthly Sales Summary + Running Total
-------------------------------------------------

-- Step 1: CTE to calculate monthly totals
WITH CTE_Monthly_Summery AS
(
    SELECT
        DATETRUNC(MONTH, OrderDate) AS OrderMonth,
        COUNT(OrderID) AS TotalOrders,
        SUM(Quantity) AS TotalQuantity,
        SUM(Sales) AS TotalSales
    FROM Sales.Orders
    GROUP BY DATETRUNC(MONTH, OrderDate)
)

-- Step 2: Running Total using Window Function
SELECT
    OrderMonth,
    TotalSales,
    SUM(TotalSales) OVER(
        ORDER BY OrderMonth
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotal
FROM CTE_Monthly_Summery


-------------------------------------------------
-- Same Task Using VIEW
-------------------------------------------------

-- Drop view if already exists
IF OBJECT_ID('Sales.V_Monthly_Summery', 'V') IS NOT NULL
    DROP VIEW Sales.V_Monthly_Summery;
GO

-- Create view for monthly summary
CREATE VIEW Sales.V_Monthly_Summery AS
(
    SELECT
        DATETRUNC(MONTH, OrderDate) AS OrderMonth,
        COUNT(OrderID) AS TotalOrders,
        SUM(Quantity) AS TotalQuantity,
        SUM(Sales) AS TotalSales
    FROM Sales.Orders
    GROUP BY DATETRUNC(MONTH, OrderDate)
)

-- Query view + Running Total
SELECT
    OrderMonth,
    TotalSales,
    SUM(TotalSales) OVER(
        ORDER BY OrderMonth
    ) AS RunningTotal
FROM Sales.V_Monthly_Summery


-------------------------------------------------
-- TASK 2: View Combining Multiple Tables
-------------------------------------------------

-- Combines Orders + Products + Customers + Employees
IF OBJECT_ID('Sales.V_Order_Details', 'V') IS NOT NULL
    DROP VIEW Sales.V_Order_Details;
GO

CREATE VIEW Sales.V_Order_Details AS
(
    SELECT
        o.OrderID,
        o.OrderDate,
        p.Product,
        p.Category,
        CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,
        c.Country AS CustomerCountry,
        CONCAT(e.FirstName,' ',e.LastName) AS SalesPersonName,
        e.Department,
        o.Sales,
        o.Quantity
    FROM Sales.Orders o
    LEFT JOIN Sales.Products p
        ON o.ProductID = p.ProductID
    LEFT JOIN Sales.Customers c
        ON o.CustomerID = c.CustomerID
    LEFT JOIN Sales.Employees e
        ON o.SalesPersonID = e.EmployeeID
)

-- View output
SELECT * FROM Sales.V_Order_Details


-------------------------------------------------
-- TASK 3: EU Team View (Exclude USA Data)
-------------------------------------------------
-- Example of Row Level Security filtering

IF OBJECT_ID('Sales.V_Order_Details_EU', 'V') IS NOT NULL
    DROP VIEW Sales.V_Order_Details_EU;
GO

CREATE VIEW Sales.V_Order_Details_EU AS
(
    SELECT
        o.OrderID,
        o.OrderDate,
        p.Product,
        p.Category,
        CONCAT(c.FirstName,' ',c.LastName) AS CustomerName,
        c.Country AS CustomerCountry,
        CONCAT(e.FirstName,' ',e.LastName) AS SalesPersonName,
        e.Department,
        o.Sales,
        o.Quantity
    FROM Sales.Orders o
    LEFT JOIN Sales.Products p
        ON o.ProductID = p.ProductID
    LEFT JOIN Sales.Customers c
        ON o.CustomerID = c.CustomerID
    LEFT JOIN Sales.Employees e
        ON o.SalesPersonID = e.EmployeeID
    WHERE c.Country != 'USA'
)

-- EU filtered data
SELECT * FROM Sales.V_Order_Details_EU
