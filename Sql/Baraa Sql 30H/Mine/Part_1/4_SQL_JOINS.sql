USE MyDatabase;


-- SQL JOINS
-- ROW LEVEL JOINING	- NO, INNER, LEFT, RIGHT, FULL, SELF -  LEFT-ANTI, RIGHT-ANTI, FULL-ANTI, CROSS (~JOIN)
-- COLUMN LEVEL JOINING - UNION, UNION ALL, EXCEPT, INTERSECT

-- Inner Join (common)
/* Get all customers along with their orders
   But only customers who have placed an Order */

SELECT	
	customers.id,
	customers.first_name,
	orders.order_id,
	orders.sales
FROM customers
INNER JOIN orders
ON orders.customer_id = customers.id;

-- Alias
SELECT	
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
INNER JOIN orders AS o
ON o.customer_id = c.id;


-- Left Join
/*	Get all customers along with their orders,
	including those without orders. */
SELECT 
	c.id,
	c.first_name,
	c.country,
	o.order_id,
	o.order_date,
	o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id;

SELECT 
	c.id,
	c.first_name,
	c.country,
	o.order_id,
	o.order_date,
	o.sales
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id;

-- Right Join
/*	Get all customers along with their orders,
	including orders without matching customers. */

SELECT 
	c.id,
	c.first_name,
	c.country,
	o.order_id,
	o.order_date,
	o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id;

-- Full Join (return all rows from both table)
/*	Get all customers along with their orders,
	even if there's no match */
SELECT 
	c.id,
	c.first_name,
	c.country,
	o.order_id,
	o.order_date,
	o.sales
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id;


-- ************ ADVANCED SQL JOIN ************
-- Left Anti Join - (Returns Row from LEFT that has NO MATCH in RIGHT)
-- Get all customers who haven't placed any order
SELECT 
	c.id,
	c.first_name,
	c.country,
	o.order_id,
	o.order_date,
	o.sales
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

-- Right Anti Join - (Returns Row from RIGHT that has NO MATCH in LEFT)
-- Get orders that have invalid customers or without matching customers (RIGHT & LEFT)
SELECT 
	c.id,
	c.first_name,
	c.country,
	o.order_id,
	o.order_date,
	o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;

SELECT 
	c.id,
	c.first_name,
	c.country,
	o.order_id,
	o.order_date,
	o.sales
FROM orders AS o
LEFT JOIN customers AS c 
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- Full Anti Join - (Returns Only Rows that Don't Match in either Tables)
/*
	Find customers without orders
	and orders without customers
*/
SELECT 
	*
FROM customers AS c
FULL JOIN orders AS o
ON o.customer_id = c.id
WHERE 
	o.customer_id IS NULL OR 
	c.id IS NULL;




-- Challanges
/*
	Get all customers along with their orders,
	but only for customers who have placed an order
*/
SELECT *
FROM customers
INNER JOIN orders
ON orders.customer_id = customers.id;

/*
	Get all customers along with their orders,
	but only for customers who have placed an order (Without Inner Join)
*/

SELECT *
FROM customers
FULL JOIN orders
ON orders.customer_id = customers.id
WHERE customers.id IS NOT NULL AND orders.order_id IS NOT NULL;


-- Cross Join - ()
/*
	Generate all posibble combinations of
	customers and orders
*/
SELECT *
FROM customers
CROSS JOIN orders;

SELECT *
FROM customers, orders;

-- Multi Join 
/*
	Using SalesDB, Retrive a list of all orders, along with
	the related customer, product, and employee details
	Order Id, Customer's Name, Product Name, quantity, Price, Sales, Sales person's name
*/
USE SalesDB;

SELECT 
	o.OrderID,
	CONCAT (c.FirstName, ' ', c.LastName) AS CustomerName,
	p.Product As ProductName,
	o.Quantity,
	p.Price,
	o.Sales,
	CONCAT (e.FirstName, ' ', e.LastName) AS SalesPersonName
FROM Sales.Orders o
LEFT JOIN Sales.Customers c
ON  o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products p
ON  o.ProductID = p.ProductID 
LEFT JOIN Sales.Employees e
ON o.SalesPersonID = e.EmployeeID;


-- 4:02:00