USE SalesDB

-- ===================== Advanced SQL Techniques =====================

-- We use Subqueries, CTE, Views, Temp Tables, CTAS (Create Table As Select)
-- to simplify complex queries, improve readability, and manage data efficiently.

-- -------------------------------------------------------------------
-- STORAGE TYPES (SQL SERVER VIEW)
-- -------------------------------------------------------------------
-- DISK	  → storage is logically divided into 3 parts:
		-- 1. USER   → Stores actual business data (tables, indexes)
		-- 2. CACHE  → Stores frequently used data pages in memory (buffer cache)
		-- 3. TEMP   → Stores temporary data required during query execution
-- CACHE  → Frequently accessed data stored in memory for fast access
-- TEMP   → Temporary storage (temp tables, table variables, work tables)

-- -------------------------------------------------------------------
-- USER DATA STORAGE
-- -------------------------------------------------------------------
-- User tables store actual business data (Customers, Sales, Orders, etc.)

SELECT *
FROM Sales.Customers;   -- Fetch all customer records from user table

-- -------------------------------------------------------------------
-- SYSTEM CATALOG (META DATA)
-- -------------------------------------------------------------------
-- System catalog stores information ABOUT database objects
-- (tables, columns, data types, constraints)

SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Customers';   -- Shows column details of Customers table

-- -------------------------------------------------------------------
-- TEMPORARY DATABASE (tempdb)
-- -------------------------------------------------------------------
-- tempdb is a system database used for temporary objects
-- (Temp tables, CTE processing, sorting, indexing, cursors)

USE tempdb;

SELECT *
FROM INFORMATION_SCHEMA.COLUMNS;
-- Shows metadata of objects created temporarily in tempdb
