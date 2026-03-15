USE MyDatabase; 
-- this is a comment
/* Multiline comment */


-- ***** DQL (Data Query Language) - (SELECT) *****


-- Retrieve Customers Data
SELECT *			-- CLAUSE
FROM customers;		-- CLAUSE

SELECT *
FROM orders;

SElECT id, first_name	-- Identifier
FROM customers;

/*
 (5)SELECT
 (5)DISTINCT
 (2)TOP
 (1)FROM
 JOIN 
 (2)WHERE
 (3)GROUP BY 
 (4)HAVING
 (6)ORDER BY
*/


SElECT * 
FROM customers 
WHERE score != 0;	-- CLAUSE

SElECT * 
FROM customers 
WHERE country = 'Germany';

SElECT * 
FROM customers 
WHERE country = 'Germany'
ORDER BY id DESC;

-- Nested Sorting - Order By
SElECT * 
FROM customers
ORDER BY 
		country ASC,
		score DESC;

-- Group By
SELECT 
	country, 
	SUM(score) AS total_score	-- FUNCTION
FROM customers
GROUP BY country ;

SELECT 
	country, 
	first_name,
	SUM(score) AS total_score
FROM customers
GROUP BY country,first_name;
-- find total score and total number of customers for each country
SELECT 
	count(id) AS total_count,
	sum(score) AS total_score,
	country
FROM customers
GROUP BY country;


-- HAVING 

SELECT 
	country,
	sum(score)
FROM customers
GROUP BY country
HAVING sum(score) > 800;

SELECT 
	country,
	sum(score)
FROM customers
WHERE score > 400
GROUP BY country
HAVING sum(score) > 800;


/* 
	find the average score for each country
	considering only customers with score not equal to 0
	and return only those countries where avg score > 430
*/

SELECT
	country,
	AVG(score) avg_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430;


-- DISTINCT (Remove Duplicates)
SElECT DISTINCT
	country
FROM customers;

-- TOP (Limit Your Data)
SELECT TOP 3
	*
FROM customers;
	-- Read highest 3 customers based on score
SELECT TOP 3
	*
FROM customers
ORDER BY score DESC;
	-- Read lowest 2 customer based on score
SELECT TOP 2
	*
FROM customers
ORDER BY score ASC;
	-- Read most recent 2 orders
SELECT TOP 2
	*
FROM orders
ORDER BY order_date DESC;

-- static selection
SELECT 12 AS static_number;
SELECT 'HELLO' AS static_string;
SELECT 
	id,
	first_name,
	12 AS age,
	'New' AS customer_type5
FROM customers;



-- Pagination

SELECT TOP 3 *
FROM customers

-- SELECT TOP 3 SCORE PERSON
SELECT TOP 3 *
FROM customers
ORDER BY score DESC;

-- PAGINATION
SELECT *
FROM customers
ORDER BY id
OFFSET 2 ROWS -- SKIP
FETCH NEXT 2 ROWS ONLY; -- TAKE

