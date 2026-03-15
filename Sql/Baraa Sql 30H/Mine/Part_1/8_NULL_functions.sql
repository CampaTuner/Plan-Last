
USE SalesDB;
-- ISNULL()
SELECT ISNULL(NULL, 1);
-- COALESCE() - Return the first non-null value from a list
SELECT COALESCE(NULL, NULL,NULL, 'N/A');

-- find average score of customerrs
SELECT
	count(score),
	count(COALESCE(score, 0))
FROM Sales.Customers;

SELECT
	*,
	COALESCE(score, 0) Score2,
	AVG(score) OVER() AS AvgScore1,
	AVG(COALESCE(score, 0)) OVER() AS AvgScore2
FROM Sales.Customers;

-- Display the full name of customer in a single field
SELECT
	CustomerID,
	FirstName,
	LastName,
	FirstName +' '+ LastName  AS fullName1 ,
	FirstName +' '+ COALESCE(LastName, '') AS fullName2 ,
	Score,
	Score + 10 AS ScoreWithWrongBonus,
	COALESCE(Score, 0) + 10 AS ScoreWithBonus 
FROM Sales.Customers;

-- Using Join

select * FROM test.Table1;
select * FROM test.Table2;

SELECT 
	t1.Year,
	t1.Type,
	t1.Orders,
	t2.Sales
FROM test.Table1 t1
INNER JOIN test.Table2 t2
ON t1.Year = t2.Year
AND t1.Type = t2.Type;

SELECT 
	t1.Year,
	COALESCE(t1.Type, 'NA') AS Type,
	t1.Orders,
	t2.Sales
FROM test.Table1 t1
INNER JOIN test.Table2 t2
ON t1.Year = t2.Year
AND COALESCE(t1.Type, '') = COALESCE(t2.Type, '');


-- For Sorting Data
-- Sort the customers from lowest to highest scores, with NULLs apperar last
SELECT
	*,
	COALESCE(Score, 99999)
FROM Sales.Customers
ORDER BY COALESCE(Score, 99999)
-- Professional Way
SELECT
	*,
	CASE WHEN Score IS NULL THEN 1 ELSE 0 END AS Flag
FROM Sales.Customers
ORDER BY Flag, Score

-- NULLIF() - Compare two expressions Returns: NULL if = | First Value if !=
SELECT NULLIF('hello', 'hello');
SELECT NULLIF('hello1', 'hello2');

-- Divide By Zero
-- Find the sales price for each order by dividing the sales by the qty
SELECT
	*,
	Sales/NULLIF(Quantity, 0) AS Price
FROM Sales.Orders

-- IS NULL | IS NOT NULL - Returns True if value not NULL, False if value NULL
-- Identify Customers who have no scores
SELECT
	CustomerID,
	FirstName,
	Score
FROM Sales.Customers
WHERE Score IS NULL
-- Identify Customers who have scores
SELECT
	CustomerID,
	FirstName,
	Score
FROM Sales.Customers
WHERE Score IS NOT NULL


-- ISNULL in ANTI JOINS
-- list all details for customer who have not placed any order
SELECT 
	s.OrderID,
	s.ProductID,
	s.CustomerID,
	c.*

FROM Sales.Orders s
FULL JOIN Sales.Customers c
ON s.CustomerID = c.CustomerID
WHERE ORDERID IS NULL;


-- NULL vs EMPTY vs SPACE

WITH Orders As(
	SELECT 1 Id, 'A' Category UNION
	SELECT 2, NULL UNION
	SELECT 3, ''  UNION
	SELECT 4, ' '
)
-- For Data Cleanup we use policy like Trim, All Nulls, All 'Unknown'
SELECT 
	*,
	DATALENGTH(Category) as Length, 
	TRIM(Category) AS Policy1,
	NULLIF(TRIM(Category), '') AS Policy2,
	COALESCE(NULLIF(TRIM(Category), ''), 'unknown') AS Policy3
FROM Orders;

-- 8:08:00
