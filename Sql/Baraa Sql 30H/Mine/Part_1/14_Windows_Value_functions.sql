-- 11:56:00
USE SalesDB;

-- ***** WINDOW VALUE FUNCTIONS *****
--- LEAD(), LAG(), FIRST_VALUE(), LAST_VALUE()

-- -----------------------------------------------------------------------------|
-- LEAD(expr, offset, default)
-- Access a value from the next row within a window
-- LEAD(Sales, 2, 10) OVER (PARTITION BY ProductID ORDER BY OrderDate)

-- LAG(expr, offset, default)
-- Access a value from the prev row within a window
-- LEAD(Sales, 2, 10) OVER (PARTITION BY ProductID ORDER BY OrderDate)


-- Mom Analysis (Month over Month) 
-- Analyze the month-over-month(MoM) performance by finding %change in sales btw curr & prev month

SELECT 
	*,
	t.TotalSalesByMonth - t.PrevMonthSales AS MoM_Change,
	CONCAT(ROUND(CAST((t.TotalSalesByMonth - t.PrevMonthSales) AS FLOAT) / t.PrevMonthSales  * 100, 1), '%') AS MoM_ChangePercentage
FROM(
	SELECT
		MONTH(OrderDate) AS OrderMonth,
		SUM(Sales) AS TotalSalesByMonth,
		LAG(SUM(Sales)) OVER(ORDER BY MONTH(OrderDate)) AS PrevMonthSales
	FROM Sales.Orders
	GROUP BY (MONTH(OrderDate))
) t

-- Customer Retention Analysis
-- Analyze customer loyality by ranking customers based on the avg no of days btw orders
SELECT
    y.*,
    RANK() OVER (ORDER BY AvgOrderGapByDay) AS [Rank]
FROM (
    SELECT
        CustomerId,
        AVG(DaysUntilNextOrder) AS AvgOrderGapByDay
    FROM (
        SELECT 
            CustomerID,
            DATEDIFF(
                DAY,
                OrderDate,
                LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)
            ) AS DaysUntilNextOrder
        FROM Sales.Orders
    ) x
    WHERE DaysUntilNextOrder IS NOT NULL
    GROUP BY CustomerId
) y;

-- -----------------------------------------------------------------------------|
-- FIRST_VALUE()
-- Access a value from the first row within a window
-- FIRST_VALUE(Sales) OVER(ORDER BY Month)

-- LAST_VALUE()
-- Access a value from the last row within a window
-- LAST_VALUE(Sales) OVER(ORDER BY Month)

-- Comparision Analysis
-- Find Lowest and highest sales for each product
-- And Find the difference in sales btw curr and lowest sales
SELECT
    OrderID,
    OrderDate,
    ProductID,
    Sales,
    FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales ASC) LowestSalesByProduct,
    MIN(Sales) OVER(PARTITION BY ProductID) LowestSalesByProduct2,
    Sales - MIN(Sales) OVER(PARTITION BY ProductID) AS DifferenceSales,

    LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) HighestSalesByProduct,
    FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC) HighestSalesByProduct2,
    MAX(Sales) OVER(PARTITION BY ProductID) HighestSalesByProduct3
FROM Sales.Orders
