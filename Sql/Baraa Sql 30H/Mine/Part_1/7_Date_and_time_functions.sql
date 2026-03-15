-- Date & Time Functions

-- ***** DATETIME FUNCTIONS *****
USE SalesDB;

/*
	Part Extraction - DAY(int), MONTH(int), YEAR(int), DATEPART(int), DATENAME(str), DATETRUNC(datetime), EOMONTH(Date)
	Format & Casting - FORMAT, CONVERT, CAST
	Calculations - DATEADD, DATEDIFF
	Validation - ISDATE
*/

SELECT
	CreationTime,
	DAY(CreationTime) AS [Day],
	MONTH(CreationTime) AS [Month],
	YEAR(CreationTime) AS [Year]
FROM Sales.Orders;

SELECT
	CreationTime,
	DATEPART(YEAR, CreationTime ) As [Year],
	DATEPART(MONTH, CreationTime ) As [Month],
	DATEPART(DAY, CreationTime ) As [Day],
	DATEPART(HOUR, CreationTime ) As [Hour],
	DATEPART(MINUTE, CreationTime ) As [Minute],
	DATEPART(SECOND, CreationTime ) As [Second],
	DATEPART(QUARTER, CreationTime ) As [Quarter],
	DATEPART(WEEK, CreationTime ) As [Week]
FROM Sales.Orders;

SELECT
	CreationTime,
	DATENAME(MONTH, CreationTime),
	DATENAME(WEEKDAY, CreationTime)
FROM Sales.Orders;

SELECT 
	CreationTime,
	DATETRUNC(MINUTE, CreationTime),
	DATETRUNC(HOUR, CreationTime),
	DATETRUNC(SECOND, CreationTime),
	DATETRUNC(YEAR, CreationTime),
	DATETRUNC(MONTH, CreationTime),
	DATETRUNC(DAY, CreationTime)
FROM Sales.Orders

SELECT 
	CreationTime,
	EOMONTH(CreationTime) AS [End of Month],
	CAST(DATETRUNC(MONTH, CreationTime ) AS DATE) AS [First of Month]
FROM Sales.Orders

-- Part Extraction For Example

-- How many orders were placed each year?
SELECT 
	DATETRUNC(YEAR, CreationTime) AS [year],
	COUNT(Sales)
FROM Sales.Orders
GROUP BY DATETRUNC(YEAR, CreationTime);

-- How many orders were placed each month?
SELECT
	DATENAME(MONTH, CreationTime) AS [Month],
	COUNT(Sales) AS [Total Orders]
FROM Sales.Orders
GROUP BY DATENAME(MONTH, CreationTime);

-- How many orders were placed during month `February`?
SELECT
	*
FROM Sales.Orders
WHERE DATENAME(MONTH, CreationTime) = 'February';
-- OR
SELECT
	*
FROM Sales.Orders
WHERE MONTH(CreationTime) = 2;

-- Format & Casting - (FORMAT | CONVERT | CAST)
USE SalesDB;

SELECT 
	*,
	FORMAT(CreationTime, 'dd'),
	FORMAT(CreationTime, 'ddd'),
	FORMAT(CreationTime, 'dddd'),
	FORMAT(CreationTime, 'MM'),
	FORMAT(CreationTime, 'MMM'),
	FORMAT(CreationTime, 'MMMM'),
	FORMAT(CreationTime, 'yyyy'),
	FORMAT(CreationTime, 'dddd/MM/yyyy')
FROM Sales.Orders;

-- Show CreationTime using the following format: Day Wed Jan Q1 2025 12:34:56 PM
SELECT 
	'Day ' + FORMAT(CreationTime, 'dd MMM ') + 'Q' + DATENAME(QUARTER, CreationTime) + FORMAT(CreationTime, ' yyyy HH:mm:ss tt') AS [TIME]
FROM Sales.Orders;

SELECT 
	FORMAT(OrderDate, 'MMM yyyy'),
	COUNT(*)
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM yyyy');

SELECT 'N', FORMAT(1234.56, 'N')
SELECT 'P', FORMAT(14.56, 'P')
SELECT 'C', FORMAT(1234.56, 'C')
SELECT 'E', FORMAT(1234.56, 'E')
SELECT 'F', FORMAT(1234.56, 'F')
SELECT 'N0', FORMAT(1234.56, 'N0')
SELECT 'N1', FORMAT(1234.56, 'N1')
SELECT 'N2', FORMAT(1234.56, 'N2')
SELECT 'Today', FORMAT(GETDATE(), 'D' ,'hi-IN')


-- CONVERT() - Converts a date or time value to a diff data type
SELECT 
	CONVERT(INT, '123'),
	CONVERT(DATE, '2026-01-20'),
	CONVERT(DATE, CreationTime), -- DATETIME to DATE
	CONVERT(VARCHAR, CreationTime, 32), -- USA format - mm:dd:yyyy
	CONVERT(VARCHAR, CreationTime, 34) -- UEUROSA format - dd:mm:yyyy
FROM Sales.Orders;

-- CAST() - Converts a value to a specific data type
SELECT 
	CAST('123' AS INT),
	CAST(123 AS VARCHAR),
	CAST('2026-01-20' AS DATE),
	CAST('2026-01-20' AS DATETIME)
FROM Sales.Orders;


-- Calculations (DATEADD, DATEDIFF)
SELECT
	DATEADD(YEAR, 2, '2026-01-20'),
	DATEADD(MONTH, -3, '2026-01-20'),
	DATEADD(DAY, 3, '2026-01-20')
FROM Sales.Orders

SELECT
	OrderDate,
	ShipDate,
	DATEDIFF(YEAR, OrderDate, ShipDate),
	DATEDIFF(MONTH, OrderDate, ShipDate),
	DATEDIFF(DAY, OrderDate, ShipDate)
FROM Sales.Orders
SELECT
	FirstName,
	LastName,
	DATEDIFF(YEAR, BirthDate, GETDATE() )
FROM Sales.Employees

-- Find the average shipping duration in days each month
SELECT
	FORMAT(OrderDate, 'MMM yyyy'),
	AVG(DATEDIFF(DAY, OrderDate, ShipDate))
FROM Sales.Orders
GROUP BY FORMAT(OrderDate, 'MMM yyyy')
-- FIND the number of days between each order and previous order
SELECT
	OrderID,
	OrderDate AS CurrentOrderDate,
	LAG(OrderDate) OVER (ORDER BY OrderDate) PreviousDate,
	DATEDIFF(DAY, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) AS NoOfDays
FROM Sales.Orders


-- Validation (ISDATE) - check if value is a date.
SELECT ISDATE('2026-01-20')
SELECT ISDATE('2026')
SELECT ISDATE('1234')
SELECT ISDATE('20-08-2026')
SELECT ISDATE('08')


SELECT 
    t.OrderDate,
    ISDATE(t.OrderDate),
    CASE 
        WHEN ISDATE(t.OrderDate) = 1 
            THEN TRY_CAST(t.OrderDate AS DATETIME)
        ELSE '9999-11-11'
    END AS newDate
FROM
(
    SELECT '2025-08-20' AS OrderDate UNION
    SELECT '2025-08-21' UNION
    SELECT '2025-08-22' UNION
    SELECT '2025-08'
) t;

-- 7:00:00
