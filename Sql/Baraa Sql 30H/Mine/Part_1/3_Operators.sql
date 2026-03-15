-- 2:03:45
USE MyDatabase;

/*
	1. Comparison Operator (= < > =! <> >= <=)
	2. Logical Oerator (AND, OR, NOT)
	3. Range Operator (BETWEEN)
	4. Membership Operator (IN, NOT IN)
	5. Search Operator (LIKE)
*/

-- ---------------- Comparison Operator (= < > =! <> >= =) ----------------
SELECT * 
FROM customers
WHERE country = 'Germany';

SELECT * 
FROM customers
WHERE country != 'Germany'; -- <> same as !=

SELECT * 
FROM customers
WHERE score < 500;

SELECT * 
FROM customers
WHERE score <= 500;

SELECT *
FROM customers
WHERE score > 500;

SELECT * 
FROM customers
WHERE score >= 500;

-- ---------------- Logical Oerator (AND, OR, NOT) ----------------
SELECT * 
FROM customers
WHERE country = 'USA' AND score > 500;

SELECT * 
FROM customers
WHERE country = 'USA' OR score > 500;

SELECT * 
FROM customers
WHERE NOT score < 500;

-- ---------------- Range Operator (BETWEEN) ----------------
SELECT *
FROM customers
WHERE score >= 100 AND score <= 500;

SELECT *
FROM customers
WHERE score BETWEEN 100 AND 500;

SELECT *
FROM customers
WHERE country = 'Germany' OR country = 'USA';

-- ---------------- Membership Operator (IN, NOT IN) ----------------

SELECT *
FROM customers
WHERE country IN ('Germany' ,'USA');

SELECT *
FROM customers
WHERE country NOT IN ('Germany');

-- ---------------- Search Operator (Like) - Search for pattern in text ----------------
SELECT *
FROM customers
WHERE first_name LIKE 'M%'; -- name start with 'M'

SELECT *
FROM customers
WHERE first_name LIKE '%n'; -- name ends with 'n'

SELECT *
FROM customers
WHERE first_name LIKE '%r%'; -- name contains 'r'

SELECT *
FROM customers
WHERE first_name LIKE '__r%'; -- name has 'r' in the third position

