USE SalesDB

-- 1. Display each product’s ProductID, Product, Price, and the average price of all products using a scalar subquery in SELECT.
SELECT
	*,
	(SELECT AVG(Price) FROM Sales.Products)
FROM Sales.Products

-- 2. Find all orders where the Sales amount is greater than the average Sales of all orders using a scalar subquery in WHERE
SELECT
	*
FROM Sales.Orders
WHERE Sales > (SELECT AVG(Sales) FROM Sales.Orders)

-- 3. Using a subquery in the FROM clause, display products whose Price is higher than the overall average product price.
SELECT
	*
FROM(
	SELECT 
		*,
		(SELECT AVG(Price) FROM Sales.Products) AS AvgPrice
	FROM Sales.Products
)t
WHERE t.Price > t.AvgPrice

-- 4. Show all orders placed by customers who belong to Germany or USA using a subquery with IN.
SELECT
	*
FROM Sales.Orders
WHERE CustomerID IN (
					SELECT
						CustomerID
					FROM Sales.Customers
					WHERE Country = 'USA' OR Country = 'Germany'
					)
-- 5. Display all customers along with their total number of orders using a subquery with LEFT JOIN.
SELECT
	*
FROM Sales.Customers AS s
LEFT JOIN
	(
	SELECT 
		CustomerID,
		COUNT(*) AS TotalOrder
	FROM Sales.Orders
	GROUP BY CustomerID
	) j
ON j.CustomerID = s.CustomerID

-- 6. For each customer, show customer details and total orders placed using a correlated subquery.
SELECT
	*,
	(SELECT COUNT(*) AS TotalOrder FROM Sales.Orders AS s WHERE s.CustomerID = c.CustomerID)
FROM Sales.Customers AS c
-- 7. Find all products whose Price is greater than ANY product priced below 20 using a subquery with ANY.
SELECT
	*
FROM Sales.Products
WHERE Price > ANY (
					SELECT
						Price
					FROM Sales.Products
					WHERE Price < 20
					)
-- 8. Find employees whose Salary is greater than ALL salaries of female employees,
SELECT
	*
FROM Sales.Employees
WHERE Salary > ALL (
	SELECT
		Salary
	FROM Sales.Employees
	WHERE Gender = 'F'
)

-- 9. Show all customers who have placed at least one order using a subquery with EXISTS.
SELECT
	*
FROM Sales.Customers AS c
WHERE EXISTS
	(
		SELECT 1
		FROM Sales.Orders AS o
		WHERE c.CustomerID = o.CustomerID
	)

-- 10. Show all customers who have never placed any order using a subquery with NOT EXISTS.

-- 11. Display customers whose total Sales amount is greater than the average total Sales of all customers using a subquery.

-- 12. Find the product(s) that have the maximum Price using a scalar subquery.

-- 13. Show orders that were placed on the same date as the most recent order using a subquery.

-- 14. Display employees whose Salary is equal to the minimum Salary in the company using a subquery.

-- 15. Find customers who have placed more orders than ANY customer from Germany using a subquery.