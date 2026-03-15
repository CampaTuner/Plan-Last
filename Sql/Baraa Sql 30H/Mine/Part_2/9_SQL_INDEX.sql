/*==============================================================
                📌 SQL SERVER INDEX MASTER NOTES
==============================================================

✅ INDEX = Data structure that improves query performance

Indexes help SQL Server quickly locate rows instead of scanning
the entire table.

--------------------------------------------------------------
WHY INDEXES ARE IMPORTANT?
--------------------------------------------------------------
✔ Faster SELECT queries (Search, Filter, Join)
✔ Improves ORDER BY and GROUP BY performance

⚠ Trade-Off:
- INSERT / UPDATE / DELETE becomes slower
  because indexes must also be updated

==============================================================
*/


/*==============================================================
                ✅ 1. CLUSTERED INDEX
==============================================================

- Clustered index defines the PHYSICAL order of data in a table
- Table rows are stored in sorted order based on index key

📌 Key Points:
✔ Only ONE clustered index per table
✔ Best for Primary Key lookups
✔ Best for range queries (BETWEEN, ORDER BY)

Example:
*/

CREATE CLUSTERED INDEX idx_CustomerID
ON Sales.DBCustomers(CustomerID);

/*
👉 Data is physically arranged by CustomerID
*/


/*==============================================================
                ✅ 2. NON-CLUSTERED INDEX
==============================================================

- Non-clustered index is a separate structure from table data
- Stores index key + pointer to actual row

📌 Key Points:
✔ Multiple non-clustered indexes allowed
✔ Best for WHERE filters, JOIN columns, Foreign Keys

Example:
*/

CREATE NONCLUSTERED INDEX idx_LastName
ON Sales.DBCustomers(LastName);

/*
👉 Table row order does NOT change
👉 Index just points to the row location
*/


/*==============================================================
                ✅ 3. COMPOSITE INDEX (Multi-column)
==============================================================

- Index created using more than one column
- Helps when query filters multiple columns together

Example:
*/

CREATE INDEX idx_CountryScore
ON Sales.DBCustomers(Country, Score);

/*
Used for queries like:

SELECT *
FROM Sales.DBCustomers
WHERE Country='USA' AND Score > 500;
*/


/*==============================================================
                ✅ 4. HEAP TABLE (No Clustered Index)
==============================================================

- Table without clustered index is called HEAP
- Data stored randomly (unsorted)

📌 Key Points:
✔ Fast INSERT operations
❌ Slow searching for large tables

Example:
*/

SELECT *
INTO FactInternetSales_HP
FROM FactInternetSales;


/*==============================================================
                ✅ 5. ROWSTORE INDEX (Traditional Index)
==============================================================

- Default storage type in OLTP systems
- Data stored row-by-row

Best For:
✔ Transaction-based queries (Banking, E-commerce)

Example:
*/

SELECT *
INTO FactInternetSales_RS
FROM FactInternetSales;

CREATE CLUSTERED INDEX idx_FactInternetSales_RS_PK
ON FactInternetSales_RS (SalesOrderNumber, SalesOrderLineNumber);


/*==============================================================
                ✅ 6. COLUMNSTORE INDEX
==============================================================

- Stores data column-by-column instead of row-by-row
- Best for Analytical Queries (OLAP)

Best For:
✔ Data Warehouses
✔ Aggregations (SUM, COUNT, AVG)

--------------------------------------------------------------
Types:
--------------------------------------------------------------

1️⃣ Clustered Columnstore Index
- Converts entire table into column format

2️⃣ Nonclustered Columnstore Index
- Columnstore index on specific columns only
*/

-- Clustered Columnstore Index (Whole Table)

CREATE CLUSTERED COLUMNSTORE INDEX idx_DBCustomers_CS
ON Sales.DBCustomers;

-- Nonclustered Columnstore Index (Selected Columns)

CREATE NONCLUSTERED COLUMNSTORE INDEX idx_DBCustomers_FirstName
ON Sales.DBCustomers (FirstName);


/*==============================================================
                ✅ HEAP vs ROWSTORE vs COLUMNSTORE
==============================================================

HEAP          → Fast Insert, Slow Search
CLUSTERED RS  → Best for OLTP + Primary Key
COLUMNSTORE   → Best for OLAP + Analytics

Example:
*/

-- Columnstore Table Example
SELECT *
INTO FactInternetSales_CS
FROM FactInternetSales;

CREATE CLUSTERED COLUMNSTORE INDEX idx_FactInternetSales_CS_PK
ON FactInternetSales_CS;


/*==============================================================
                ✅ 7. UNIQUE INDEX
==============================================================

- Ensures no duplicate values exist in a column

Benefits:
✔ Enforces Uniqueness
✔ Slightly improves query performance

Example:
*/

CREATE UNIQUE NONCLUSTERED INDEX idx_Products_Product
ON Sales.Products (Product);

-- Duplicate insert will fail
INSERT INTO Sales.Products (ProductID, Product)
VALUES (106, 'Caps');


/*==============================================================
                ✅ 8. FILTERED INDEX
==============================================================

- Index created only on a subset of rows

Benefits:
✔ Smaller index size
✔ Faster for targeted queries

⚠ Cannot create filtered index on clustered/columnstore

Example:
*/

CREATE NONCLUSTERED INDEX idx_Customers_Country_USA
ON Sales.Customers (Country)
WHERE Country = 'USA';

-- Uses index
SELECT * FROM Sales.Customers WHERE Country = 'USA';

-- Index NOT used
SELECT * FROM Sales.Customers WHERE Country = 'Germany';


/*==============================================================
                ✅ RIGHT INDEX SELECTION GUIDE
==============================================================

HEAP          → Fast Inserts
CLUSTERED     → Primary Key (OLTP)
COLUMNSTORE   → Analytics (OLAP)
NONCLUSTERED  → Join, Filters, Foreign Keys
FILTERED      → Subset Optimization
UNIQUE        → Enforce No Duplicates

==============================================================
*/


/*==============================================================
                ✅ INDEX MANAGEMENT (DBA)
==============================================================

Indexes require monitoring and maintenance.

--------------------------------------------------------------
1️⃣ List Indexes on a Table
--------------------------------------------------------------
*/

sp_helpindex 'Sales.DBCustomers';


/*--------------------------------------------------------------
2️⃣ Monitor Index Usage
--------------------------------------------------------------
- Shows whether indexes are being used or wasted
*/

SELECT 
    tbl.name AS TableName,
    idx.name AS IndexName,
    idx.type_desc AS IndexType,
    idx.is_primary_key AS IsPrimaryKey,
    idx.is_unique AS IsUnique,
    idx.is_disabled AS IsDisabled,
    s.user_seeks,
    s.user_scans,
    s.user_lookups,
    s.user_updates,
    s.last_user_seek,
    s.last_user_scan
FROM sys.indexes idx
JOIN sys.tables tbl
    ON idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats s
    ON s.object_id = idx.object_id 
    AND s.index_id = idx.index_id
ORDER BY tbl.name, idx.name;


/*--------------------------------------------------------------
3️⃣ Monitor Missing Indexes
--------------------------------------------------------------
- Suggests indexes SQL Server thinks are useful
*/

SELECT *
FROM sys.dm_db_missing_index_details;


/*--------------------------------------------------------------
4️⃣ Update Statistics
--------------------------------------------------------------
Statistics help SQL Server choose best execution plan

✔ Required after large data changes
*/

EXEC sp_updatestats;   -- Update stats for whole database

UPDATE STATISTICS Sales.Customers;


/*--------------------------------------------------------------
5️⃣ Monitor Fragmentation
--------------------------------------------------------------
Fragmentation = unused spaces + disorder in index pages

Fragmentation Levels:
<10%   → No Action Needed
10-30% → REORGANIZE
>30%   → REBUILD
*/

SELECT *
FROM sys.dm_db_index_physical_stats
(DB_ID(), NULL, NULL, NULL, 'LIMITED');


/*--------------------------------------------------------------
6️⃣ Fix Fragmentation
--------------------------------------------------------------*/

-- Light operation (Online)
ALTER INDEX idx_Customers_Country_USA
ON Sales.Customers
REORGANIZE;

-- Heavy operation (Rebuild from scratch)
ALTER INDEX idx_Customers_Country_USA
ON Sales.Customers
REBUILD;


/*==============================================================
                ✅ END OF INDEX NOTES
==============================================================*/
/*
    https://www.tutorialspoint.com/sql/sql-non-clustered-index.htm
    https://dotnettutorials.net/lesson/sql-server-indexes-interview-questions-answers/
    https://www.atlassian.com/data/sql/how-indexing-works
    https://www.interviewbit.com/sql-interview-questions/
*/