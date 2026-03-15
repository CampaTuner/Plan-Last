USE SalesDB
-- 🌟 What is Partitioning?
/*
	Partitioning = Dividing one huge table into smaller logical pieces (partitions)
	But SQL Server still treats it as one single table.

	So:
		1. Data is physically separated
		2. Queries become faster
		3. Maintenance becomes easier

	📌 Example:
	A Sales table with 10 years data → Partition it by year

	+ -------------------- + --------------------------------------------------------- +
	| Benefit              | Explanation                                               |
	+ -------------------- + --------------------------------------------------------- +
	| Faster Queries       | SQL scans only required partition (Partition Elimination) |
	| Easy Archiving       | Drop old partitions instantly                             |
	| Better Maintenance   | Index rebuild only on partition                           |
	| Improved Performance | Works well for very large tables                          |
	+ -------------------- + --------------------------------------------------------- +
		
	Partition Key - Column used to split data . Date (Most common), Region, CustomerID
*/

-- ## Step 1: Create Partition Function
-- Partition Function decides: How data will be divided | Boundary values
-- Data ko kis basis pe divide karna hai? SQL bhai, data ko kaise todna hai?

/*
	1. RANGE LEFT = Boundary value belongs to LEFT partition
		+ ----------- + ------------- +
		| Partition   | Data Range    |
		+ ----------- + ------------- +
		| Partition 1 | <= 2023-12-31 |
		| Partition 2 | 2024 dates    |
		| Partition 3 | 2025 dates    |
		| Partition 4 | > 2025-12-31  |
		+ ----------- + ------------- +
	2. RANGE RIGHT (Opposite)
		+ ----------- + ------------------------------ +
		| Partition   | Data Range                     |
		+ ----------- + ------------------------------ +
		| Partition 1 | < 2023-12-31                   |
		| Partition 2 | >= 2023-12-31 AND < 2024-12-31 |
		| Partition 3 | >= 2024-12-31 AND < 2025-12-31 |
		| Partition 4 | >= 2025-12-31                  |
		+ ----------- + ------------------------------ +
*/
CREATE PARTITION FUNCTION PartitionByYear(DATE)
AS RANGE LEFT FOR VALUES 
(
    '2023-12-31', 
    '2024-12-31', 
    '2025-12-31'
);

-- Step 2: Create Filegroups
-- Partition needs storage locations. Each partition can be stored in different filegroups.
-- Filegroup = Storage box 📦 | Each partition needs its own box.

/*
	Why Filegroups?
		Data can be stored separately
		Better I/O distribution
		Partition management becomes easier
*/
ALTER DATABASE SalesDB ADD FILEGROUP FG_2023;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2024;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2025;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2026;


-- Step 3: Add Data Files to Filegroups
-- Filegroup is empty until file added.
/*
	Logical vs Physical
		+ ---------------- + -------------------------- +
		| Name             | Type                       |
		+ ---------------- + -------------------------- +
		| NAME = P_2023    | Logical name inside SQL    |
		| FILENAME = '...' | Actual file stored in disk |
		+ ---------------- + -------------------------- +
*/
-- Now attach physical files (.ndf)
ALTER DATABASE SalesDB ADD FILE 
(
	NAME = P_2023, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2023.ndf'
) TO FILEGROUP FG_2023

ALTER DATABASE SalesDB ADD FILE 
(
	NAME = P_2024, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2024.ndf'
) TO FILEGROUP FG_2024

ALTER DATABASE SalesDB ADD FILE 
(
	NAME = P_2025, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2025.ndf'
) TO FILEGROUP FG_2025

ALTER DATABASE SalesDB ADD FILE 
(
	NAME = P_2026, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2026.ndf'
) TO FILEGROUP FG_2026
-- ...

-- Step 4: Create Partition Scheme
-- Partition Scheme maps: Partition → Filegroup
-- Which partition goes into which box?
/*
	Mapping Meaning:
		| Partition | Filegroup |
		+ --------- + --------- +
		| <=2023    | FG_2023   |
		| 2024      | FG_2024   |
		| 2025      | FG_2025   |
		| >2025     | FG_2026   |
		+ --------- + --------- +
*/
CREATE PARTITION SCHEME SchemePartitionByYear
AS PARTITION PartitionByYear
TO (FG_2023, FG_2024, FG_2025, FG_2026);

-- Step 5: Create Partitioned Table
-- Now table banate hain:
/*
	Partition key must be included in:
		Clustered Index
		Primary Key
		Otherwise partitioning fails.
*/
CREATE TABLE Sales.Ordered_Partitioned
(
    OrderID INT,
    OrderDate DATE,
    Sales INT
)
ON SchemePartitionByYear(OrderDate);

-- Step 6: Insert Data into Partitions
INSERT INTO Sales.Ordered_Partitioned VALUES(1, '2023-05-15', 100); -- This goes into partition FG_2023
INSERT INTO Sales.Ordered_Partitioned VALUES(2, '2024-05-15', 200); -- This goes into partition FG_2024
INSERT INTO Sales.Ordered_Partitioned VALUES(3, '2025-05-15', 300); -- This goes into partition FG_2025
INSERT INTO Sales.Ordered_Partitioned VALUES(4, '2026-05-15', 400); -- This goes into partition FG_2026
-- OR - Server automatically places rows into correct partitions based on OrderDate.
INSERT INTO Sales.Ordered_Partitioned (OrderID, OrderDate, Sales)
SELECT OrderID, OrderDate, Sales
FROM Sales.Orders;



-- Step 7: NOW YOU CAN CHECK PERFORMANCE CHECK USING EXECUTION PLAN
-- Performance check
SELECT * INTO Sales.No_part FROM Sales.Ordered_Partitioned
SELECT * FROM Sales.No_part WHERE OrderDate = '2025-05-15'
SELECT * FROM Sales.Ordered_Partitioned WHERE OrderDate = '2025-01-01'



-- FULL CLEANUP SCRIPT
-- 1. Drop Partitioned Table
DROP TABLE IF EXISTS Sales.Ordered_Partitioned;

-- 2. Drop Partition Scheme
DROP PARTITION SCHEME  SchemePartitionByYear;

-- 3. Drop Partition Function
DROP PARTITION FUNCTION  PartitionByYear;

-- 4. Remove Data Files
ALTER DATABASE SalesDB REMOVE FILE P_2023;
ALTER DATABASE SalesDB REMOVE FILE P_2024;
ALTER DATABASE SalesDB REMOVE FILE P_2025;
ALTER DATABASE SalesDB REMOVE FILE P_2026;

-- 5. Remove Filegroups
ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2023;
ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2024;
ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2025;
ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2026;



/*
	If Main Table Has Indexes, Do They Automatically Come in Partitioned Table?

	0. ❌ NO
	1. Partitioning does NOT automatically copy indexes.
	2. When you create a new partitioned table:
		👉 You must create indexes again
		(or rebuild/move them properly)

	Think like this:

	Old table = House with furniture (indexes)
		Partitioned table = New house
		When you shift to a new house…

	❌ Furniture does not automatically move
		You must move it manually.
		Same with indexes.
*/