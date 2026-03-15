-- 10:53:00
USE SalesDB;
-- ***** RANK FUNCTIONS *****
-- Top/Bottom N Analysis -> ROW_NUMBER(), RANK(), DENSE_RANK(), NTILE()
-- Distritribution Analysis -> CUME_DIST(), PERCENT_RANK()


-- ----------------------------- Top/Bottom N Analysis -------------------------
-- ROW_NUMBER()
-- Assign a unique number to each row.
-- It does'nt handle ties.

-- Rank the orders based on sales (high to low)
SELECT
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(ORDER BY Sales DESC) SalesRank_ROW
FROM Sales.Orders

-- -----------------------------------------------------------------------------

-- RANK() - 
-- Assign a rank to each row.
-- It handle ties.
-- It leaves gaps in ranking

-- Rank the orders based on sales (high to low)
SELECT
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(ORDER BY Sales DESC) SalesRank_ROW,
	RANK() OVER(ORDER BY Sales DESC) SalesRank_RANK
FROM Sales.Orders

-- -----------------------------------------------------------------------------

-- DENSE_RANK() - 
-- Assign a rank to each row.
-- It handle ties.
-- It does'nt leaves gaps in ranking

-- Rank the orders based on sales (high to low)
SELECT
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(ORDER BY Sales DESC) SalesRank_ROW,
	RANK() OVER(ORDER BY Sales DESC) SalesRank_RANK,
	DENSE_RANK() OVER(ORDER BY Sales DESC) SalesRank_DENSE_RANK
FROM Sales.Orders

-- -----------------------------------------------------------------------------
-- ROW_NUMBER | Find the top highest sales for each product (TOP-N Analysis)
SELECT *
FROM (
    SELECT
        OrderID,
        ProductID,
        Sales,
        ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS SalesRankByProduct
    FROM Sales.Orders
) t
WHERE SalesRankByProduct = 1;
-- ROW_NUMBER | Find the lowest 2 customers based on their total sale (BOTTOM-N Analysis)
SELECT *
FROM (
	SELECT
			CustomerID,
			SUM(Sales) AS TotalSales,
			ROW_NUMBER() OVER(ORDER BY SUM(Sales) ASC) AS RakBySales
	FROM Sales.Orders
	GROUP BY CustomerID
) t
WHERE RakBySales < 3
-- ROW_NUMBER |  Assign Unique ID's in to the rows table 'OrdersArchive'
SELECT
	ROW_NUMBER() OVER(ORDER BY OrderID, OrderDate) AS UniqwID,
	*
FROM Sales.OrdersArchive
-- ROW_NUMBER | Identify duplicate rows in table 'OrdersArchive' & return clean result without duplicate
SELECT 
	*
FROM(
	SELECT
		*,
		ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC) AS RankByOrderId
	FROM Sales.OrdersArchive
) t
WHERE RankByOrderId = 1;

-- -----------------------------------------------------------------------------

-- NTILE() - 
-- Divides the rows into a specified no of approximately equal groups (Buckets)

SELECT
	OrderID,
	ProductID,
	Sales,
	NTILE(1) OVER(ORDER BY Sales DESC) OneBucket,
	NTILE(2) OVER(ORDER BY Sales DESC) TwoBucket,
	NTILE(3) OVER(ORDER BY Sales DESC) ThreeBucket, -- Large group came first
	NTILE(4) OVER(ORDER BY Sales DESC) FourBucket 
FROM Sales.Orders

-- -----------------------------------------------------------------------------
-- NTILE | Segment all orders into 3 categories: high, medium, and low sale
SELECT
	*,
	CASE
        WHEN t.ThreeBucket = 1 THEN 'HIGH'
        WHEN t.ThreeBucket = 2 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS SaleCategory
FROM(
	SELECT
		OrderID,
		ProductID,
		Sales,
		NTILE(3) OVER(ORDER BY Sales DESC) ThreeBucket
	FROM Sales.Orders
) t 
-- In order to export data divide the orders into 2 groups (ETL / Load Balancing)
SELECT
	*,
	NTILE(2) OVER(ORDER BY OrderID) TwoBucket
FROM Sales.Orders

-- -------------------------- Distritribution Analysis -------------------------
-- CUME_DIST()
-- Cumulative Distribution calculates the distribution of data within a window
-- cume_dist = position no / no of rows
-- Ties: uses LAST occurrence
-- Use: find top/bottom percentage of data

-- Rank the orders based on sales (high to low)
SELECT
	OrderID,
	ProductID,
	Sales,
	CUME_DIST() OVER(ORDER BY Sales DESC) RankByCume_dist
FROM Sales.Orders

-- -----------------------------------------------------------------------------

-- PERCENT_RANK()
-- Cumulate the relative position of each row within a window
-- percent_rank = position no -1 / no of rows -1
-- Ties: uses FIRST occurrence
-- Use: percentile-style ranking

-- Rank the orders based on sales (high to low)
SELECT
	OrderID,
	ProductID,
	Sales,
	CUME_DIST() OVER(ORDER BY Sales DESC) RankByCume_dist,
	PERCENT_RANK() OVER(ORDER BY Sales DESC) RankByParcent_rank
FROM Sales.Orders

-- -----------------------------------------------------------------------------
-- Find the products that fall within the highest 40% of the prices
SELECT
	*,
	CONCAT(t.DistRank * 100, '%') AS DistRankPercentage,
	CONCAT(t.PercentRank * 100, '%') AS PercentRankPercentage
FROM(
	SELECT
		ProductID,
		Product,
		Price,
		CUME_DIST() OVER(ORDER BY Price DESC) DistRank,
		PERCENT_RANK() OVER(ORDER BY Price DESC) PercentRank
	FROM Sales.Products
)t
WHERE DistRank <= 0.4
