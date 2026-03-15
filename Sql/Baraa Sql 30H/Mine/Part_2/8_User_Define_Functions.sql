-- ============================================================
--          USER DEFINED FUNCTIONS (UDF) IN SQL SERVER
-- ============================================================

/*
    ✅ What is a User Defined Function?

    A User Defined Function (UDF) is a custom function created
    by the developer to perform a specific task repeatedly.

    SQL Server provides built-in functions,
    but when business logic is custom, we create our own function.

    ------------------------------------------------------------
    ✅ Why Use UDF?

      ✔ Code Reusability
      ✔ Cleaner Queries
      ✔ Centralized Business Logic
      ✔ Reduces Repetition

    ------------------------------------------------------------
    ✅ Important Interview Points:

    ✔ Function MUST return a value or a table
    ✔ Functions can be used inside SELECT
    ❌ Functions cannot modify database data directly
       (No INSERT/UPDATE/DELETE inside function)

    ------------------------------------------------------------
    ✅ Types of UDF in SQL Server:

    1. Scalar Function
    2. Inline Table-Valued Function
    3. Multi-Statement Table-Valued Function
*/


-- ============================================================
-- 1️. SCALAR USER DEFINED FUNCTION
-- ============================================================

/*
    Scalar Function returns a SINGLE VALUE.
*/

CREATE FUNCTION dbo.CalculateBonus
(
    @Salary INT               -- Input parameter
)
RETURNS INT                   -- Return type (single value)
AS
BEGIN

    DECLARE @Bonus INT;

    -- Business Logic
    SET @Bonus = @Salary * 0.10;

    -- Return the result
    RETURN @Bonus;

END;
GO

-- ✅ How to Use Scalar Function
SELECT dbo.CalculateBonus(50000) AS Bonus;

-- ✅ Use in Table Query
SELECT EmployeeName,
       Salary,
       dbo.CalculateBonus(Salary) AS Bonus
FROM Employees;


-- ============================================================
-- 2️. INLINE TABLE-VALUED FUNCTION (TVF)
-- ============================================================

/*
    Inline TVF returns a TABLE directly.

*/

CREATE FUNCTION dbo.GetEmployeesByDepartment
(
    @DeptName VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT EmployeeID,
           EmployeeName,
           Department,
           Salary
    FROM Employees
    WHERE Department = @DeptName
);
GO

-- ✅ How to Use Inline TVF
SELECT * FROM dbo.GetEmployeesByDepartment('HR');


-- ============================================================
-- 3️. MULTI-STATEMENT TABLE VALUED FUNCTION
-- ============================================================

/*
    ✅ Returns a TABLE but uses multiple SQL statements.

    Example:
    Return employees whose salary is above a threshold.
*/

CREATE FUNCTION dbo.HighSalaryEmployees
(
    @MinSalary INT
)
RETURNS @Result TABLE
(
    EmployeeID INT,
    EmployeeName VARCHAR(100),
    Salary INT
)
AS
BEGIN

    -- Insert matching employees into table variable
    INSERT INTO @Result
    SELECT EmployeeID,
           EmployeeName,
           Salary
    FROM Employees
    WHERE Salary >= @MinSalary;

    -- Return final table
    RETURN;

END;
GO

-- ✅ How to Use Multi-Statement TVF
SELECT * FROM dbo.HighSalaryEmployees(60000);


-- ============================================================
-- ALTER FUNCTION (Modify Existing Function)
-- ============================================================

/*
    If you want to update an existing function,
    use ALTER instead of CREATE.
*/

ALTER FUNCTION dbo.CalculateBonus(@Salary INT)
RETURNS INT
AS
BEGIN
    RETURN @Salary * 0.15;   -- Updated bonus logic
END;
GO


-- ============================================================
-- DROP FUNCTION (Delete Function)
-- ============================================================

/*
    Remove function permanently.
*/

DROP FUNCTION dbo.CalculateBonus;
GO


-- ============================================================
-- VIEW ALL USER DEFINED FUNCTIONS
-- ============================================================

-- List all UDFs in current database

SELECT name, type_desc
FROM sys.objects
WHERE type IN ('FN', 'IF', 'TF');

/*
    Type Codes:
    FN → Scalar Function
    IF → Inline Table Function
    TF → Multi-Statement Table Function
*/


-- ============================================================
-- FUNCTION LIMITATIONS (Very Important Interview)
-- ============================================================

/*
    ❌ Functions Cannot:

    - Perform INSERT/UPDATE/DELETE on permanent tables
    - Use TRY...CATCH
    - Use Transactions
    - Call Stored Procedures
    - Return multiple result sets
*/


-- ============================================================
-- FUNCTION vs STORED PROCEDURE (Most Asked)
-- ============================================================

/*
    Function:
      ✔ Must return value/table
      ✔ Can be used inside SELECT
      ❌ Cannot modify data

    Stored Procedure:
      ✔ May return multiple results
      ❌ Cannot be used inside SELECT
      ✔ Can modify data
*/


-- ============================================================
-- 🔥 Final Interview Summary
-- ============================================================

/*
    “User Defined Functions are reusable SQL programs
     that return a value or table and simplify queries
     by applying business logic.”
*/
