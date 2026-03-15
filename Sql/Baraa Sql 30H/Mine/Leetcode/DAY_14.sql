-- 1393. Capital Gain/Loss
Create Table #Stocks (stock_name varchar(15), operation varchar(5) CHECK (operation IN ('Sell', 'Buy')), operation_day int, price int)
Truncate table #Stocks
insert into #Stocks (stock_name, operation, operation_day, price) values ('Leetcode', 'Buy', '1', '1000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Buy', '2', '10')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Leetcode', 'Sell', '5', '9000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Handbags', 'Buy', '17', '30000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Sell', '3', '1010')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Buy', '4', '1000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Sell', '5', '500')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Buy', '6', '1000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Handbags', 'Sell', '29', '7000')
insert into #Stocks (stock_name, operation, operation_day, price) values ('Corona Masks', 'Sell', '10', '10000')

SELECT
	t.stock_name,
	SUM(
		CASE WHEN t.operation = 'Buy' THEN -t.TotalSale
			 ELSE t.TotalSale
		END
	) AS capital_gain_loss
FROM (
	SELECT 
		stock_name,
		operation,
		sum(price) TotalSale
	FROM #Stocks
	GROUP BY stock_name, operation
)t
GROUP BY t.stock_name


-- 1907. Count Salary Categories
Create table #Accounts (account_id int, income int)
Truncate table #Accounts
insert into #Accounts (account_id, income) values ('3', '108939')
insert into #Accounts (account_id, income) values ('2', '12747')
insert into #Accounts (account_id, income) values ('8', '87709')
insert into #Accounts (account_id, income) values ('6', '91796')

WITH CTE_Category AS (
	SELECT 'Low Salary' AS category
	UNION
	SELECT	'Average Salary'
	UNION
	SELECT	'High Salary'
)
,CTE_Account_Category AS (
	SELECT
		account_id,
		income,
		CASE
			WHEN income < 20000 THEN 'Low Salary'
			WHEN income BETWEEN 20000 AND  50000 THEN 'Average Salary'
			ELSE 'High Salary'
		END AS Category
	FROM #Accounts AS a
)

SELECT
	cc.category,
	COUNT(cac.income) AS accounts_count
FROM CTE_Category AS cc
LEFT JOIN CTE_Account_Category AS cac
ON cc.category = cac.Category
GROUP BY cc.category