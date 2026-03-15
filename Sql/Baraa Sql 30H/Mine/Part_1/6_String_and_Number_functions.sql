
-- Row-Level Functions (String, Number, Date & Time, Null, Case Statement)

/*	
	***** String Functions *****
Manipulation - [CONCAT | UPPER | LOWER | TRIM | REPLACE]
Calculation - [LEN]
String Extraction - [LEFT | RIGHT | SUBSTRING]
*/
USE SalesDB;
SELECT
	CONCAT(FirstName, ' ', LastName) AS Full_Name,
	UPPER(Country) AS country,
	LOWER(Country) AS country
FROM Sales.Customers;

SELECT 
	FirstName
FROM Sales.Customers
WHERE FirstName != TRIM(FirstName)


USE MyDatabase;
-- TRIM
SELECT 
	first_name,
	LEN(first_name) AS len_name,
	LEN(first_name) - LEN(TRIM(first_name)) AS flag
FROM customers

-- REPLACE - specific character
SELECT 
	'123-456-789' AS Phone,
	REPLACE('123-456-789', '-', '') AS CLear_Phone;

-- LEN
SELECT
	first_name,
	LEN(first_name)
FROM customers

-- LEFT - Extract specific no of char from `Start`
SELECT LEFT('MARIA', 2) 

-- RIGHT - Extract specific no of char from `End`
SELECT RIGHT('MARIA', 2) 

-- SUBSTRING - Extract part of string
SELECT SUBSTRING('HELLO WORLD', 7, LEN('HELLO WORLD') - 7+1 )

-- ------------------------------------------------------------------------------

-- ***** NUMBER FUNCTIONS *****
-- ROUND (? < 5 → no rounding | ? ≥ 5 → round up)
SELECT
	3.516,
	ROUND(3.516, 2),  -- 2 -> (3.51) | next 6, so gt 5, so 3.51 -> 3.52
	ROUND(3.516, 1), -- 1 -> (3.5) | next 1, so lt 5, so 3.5 -> 3.5
	ROUND(3.516, 0), -- 0 -> (3) | next 5, so gt= 5, so 3 -> 4
	CEILING(3.14),
	FLOOR(3.999)

-- ABS
SELECT 
	-10,
	ABS(-10),
	ABS(10)