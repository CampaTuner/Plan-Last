-- ============================================
-- STORED PROCEDURE: GetCustomerSummery
-- ============================================
-- PURPOSE:
-- This procedure generates a summary report
-- for customers of a given country.
--
-- It performs:
--   1. Data Cleanup (NULL Score → 0)
--   2. Customer Count + Average Score
--   3. Total Orders + Total Sales
--   4. Error Handling using TRY...CATCH
--
-- PARAMETER:
--   @Country → Country Name (Default = 'USA')
--
-- Example Execution:
--   EXEC GetCustomerSummery
--   EXEC GetCustomerSummery @Country = 'Germany'
-- ============================================

USE SalesDB;
GO

ALTER PROCEDURE GetCustomerSummery
    @Country NVARCHAR(50) = 'USA'
AS
BEGIN

    -- ================================
    -- TRY Block → Normal Execution
    -- ================================
    BEGIN TRY

        -- Declare variables to store results
        DECLARE @TotalCustomers INT = 0;
        DECLARE @AvgScore FLOAT = 0;

        -- ==========================================
        -- STEP 1: Data Cleanup (Fix NULL Scores)
        -- ==========================================

        -- Check if any customer has NULL Score
        IF EXISTS (
            SELECT 1
            FROM Sales.Customers
            WHERE Score IS NULL
              AND Country = @Country
        )
        BEGIN
            PRINT 'Updating NULL Scores to 0...';

            UPDATE Sales.Customers
            SET Score = 0
            WHERE Score IS NULL
              AND Country = @Country;
        END
        ELSE
        BEGIN
            PRINT 'No NULL Scores Found.';
        END


        -- ==========================================
        -- STEP 2: Customer Summary Report
        -- ==========================================

        SELECT
            @TotalCustomers = COUNT(*),
            @AvgScore = AVG(Score)
        FROM Sales.Customers
        WHERE Country = @Country;

        PRINT '-----------------------------------';
        PRINT 'Customer Summary Report';
        PRINT 'Country: ' + @Country;
        PRINT 'Total Customers: ' + CAST(@TotalCustomers AS NVARCHAR);
        PRINT 'Average Score: ' + CAST(@AvgScore AS NVARCHAR);
        PRINT '-----------------------------------';


        -- ==========================================
        -- STEP 3: Orders & Sales Report
        -- ==========================================

        PRINT 'Orders & Sales Summary...';

        SELECT
            COUNT(o.OrderID) AS TotalOrders,
            SUM(o.Sales) AS TotalSales
        FROM Sales.Orders o
        JOIN Sales.Customers c
            ON o.CustomerID = c.CustomerID
        WHERE c.Country = @Country;


        -- ==========================================
        -- Intentional Error (Testing TRY...CATCH)
        -- Uncomment to test Error Handling
        -- ==========================================
        -- SELECT 1/0;

    END TRY


    -- ================================
    -- CATCH Block → Runs if Error Occurs
    -- ================================
    BEGIN CATCH

        PRINT '===================================';
        PRINT 'An Error Occurred!';
        PRINT '===================================';

        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number : ' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error Line   : ' + CAST(ERROR_LINE() AS NVARCHAR);
        PRINT 'Procedure    : ' + ISNULL(ERROR_PROCEDURE(), 'N/A');

        PRINT '===================================';

    END CATCH

END;
GO


-- Default country = USA
EXEC GetCustomerSummery;

-- Specific Country
EXEC GetCustomerSummery @Country = 'Germany';

EXEC GetCustomerSummery @Country = 'India';

