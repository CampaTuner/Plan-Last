-- ============================================
--                TRIGGERS IN SQL
-- ============================================

/*
    ✅ What is a Trigger?

    A Trigger is a special type of Stored Procedure
    that runs automatically when a specific event happens
    on a Table or View.

    👉 It is mainly used for:
       ✔ Auditing (Logging changes)
       ✔ Enforcing business rules
       ✔ Preventing invalid operations
       ✔ Automatic actions after insert/update/delete

    --------------------------------------------
    ✅ Types of Triggers in SQL Server:

    1. DML Triggers (Data Manipulation Language)
       - AFTER Trigger
       - INSTEAD OF Trigger

    2. DDL Triggers (Data Definition Language)
       - Runs on CREATE, ALTER, DROP

    3. LOGON Triggers
       - Runs when a user logs into SQL Server
*/

-- ============================================
-- STEP 1: Create a Log Table for Auditing
-- ============================================

/*
    This table will store logs whenever
    a new employee is inserted into Employees table.
*/

CREATE TABLE Sales.EmployeeLogs
(
    LogID INT IDENTITY(1,1) PRIMARY KEY,   -- Auto-increment unique log ID
    EmployeeID INT,                        -- Employee ID that was inserted
    LogMessage VARCHAR(255),               -- Message for audit tracking
    LogDate DATE                           -- Date when event occurred
);

-- ============================================
-- STEP 2: Create AFTER INSERT Trigger
-- ============================================

/*
    ✅ Trigger Name: trg_After_Insert_Employee
    ✅ Table: Sales.Employees
    ✅ Event: AFTER INSERT

    ❌This trigger will automatically execute
    AFTER a new row is inserted into Employees table.

    🔥 Special Table Used:
       INSERTED → Holds the new inserted rows temporarily
*/
CREATE TRIGGER trg_After_Insert_Employee ON Sales.Employees
AFTER INSERT
AS
BEGIN
    -- Insert log entry into EmployeeLogs table
    INSERT INTO Sales.EmployeeLogs (EmployeeID, LogMessage, LogDate)

    SELECT
        EmployeeID,                                     -- New Employee ID
        'New Employee Added = ' + CAST(EmployeeID AS VARCHAR),
        GETDATE()                                       -- Current system date/time
    FROM INSERTED;                                      -- Inserted rows table
END;

-- ============================================
-- STEP 3: View Trigger Output Logs
-- ============================================

SELECT * FROM Sales.EmployeeLogs;

-- ============================================
-- STEP 4: Insert New Employee (Trigger Fires Automatically)
-- ============================================

/*
    When this insert query runs,
    trigger executes automatically and adds log.
*/

INSERT INTO Sales.Employees
VALUES
(6, 'Maria', 'Doe', 'HR', '1998-01-12', 'F', 8000, 3);

-- ============================================
-- STEP 5: Check Logs After Insert
-- ============================================

SELECT * FROM Sales.EmployeeLogs;

-- ============================================
-- STEP 6: Delete Trigger (If Not Needed)
-- ============================================

/*
    If you want to remove the trigger completely:
*/

DROP TRIGGER Sales.trg_After_Insert_Employee;

