-- DAY 12
-- 1193. Monthly Transactions I
Create table #Transactions (id int, country varchar(4), state varchar(10) CHECK (state IN ('approved','declined' )), amount int, trans_date date)
Truncate table #Transactions
insert into #Transactions (id, country, state, amount, trans_date) values ('121', 'US', 'approved', '1000', '2018-12-18')
insert into #Transactions (id, country, state, amount, trans_date) values ('122', 'US', 'declined', '2000', '2018-12-19')
insert into #Transactions (id, country, state, amount, trans_date) values ('123', 'US', 'approved', '2000', '2019-01-01')
insert into #Transactions (id, country, state, amount, trans_date) values ('124', 'DE', 'approved', '2000', '2019-01-07')

SELECT
	t.month,
	t.country,
	t.trans_count,
	t.approved_count,
	t.trans_total_amount,
	COALESCE(t.approved_total_amount, 0) AS approved_total_amount
FROM (
	SELECT
		FORMAT(trans_date, 'yyyy-MM') AS month,
		country,
		COUNT(*) OVER(PARTITION BY FORMAT(trans_date, 'yyyy-MM'), country ) AS trans_count,
		COUNT(
			CASE
				WHEN state = 'approved' THEN 1
			END
			) OVER(PARTITION BY FORMAT(trans_date, 'yyyy-MM'), country ) AS approved_count,
		SUM(amount) OVER(PARTITION BY FORMAT(trans_date, 'yyyy-MM'), country ) AS trans_total_amount,
		SUM(
			CASE
				WHEN state = 'approved' THEN amount
			END
		   ) OVER(PARTITION BY FORMAT(trans_date, 'yyyy-MM'), country ) AS approved_total_amount,
		ROW_NUMBER() OVER(PARTITION BY FORMAT(trans_date, 'yyyy-MM'), country ORDER BY FORMAT(trans_date, 'yyyy-MM') ) AS rn
	FROM #Transactions
)t
WHERE t.rn = 1
ORDER BY t.country DESC

-- 1204. Last Person to Fit in the Bus
Create table #Queue (person_id int, person_name varchar(30), weight int, turn int)
Truncate table #Queue
insert into #Queue (person_id, person_name, weight, turn) values ('5', 'Alice', '250', '1')
insert into #Queue (person_id, person_name, weight, turn) values ('4', 'Bob', '175', '5')
insert into #Queue (person_id, person_name, weight, turn) values ('3', 'Alex', '350', '2')
insert into #Queue (person_id, person_name, weight, turn) values ('6', 'John Cena', '400', '3')
insert into #Queue (person_id, person_name, weight, turn) values ('1', 'Winston', '500', '6')
insert into #Queue (person_id, person_name, weight, turn) values ('2', 'Marie', '200', '4')

SELECT 
	TOP 1
	t.person_name
FROM (
	SELECT
		*,
		SUM(weight) OVER(ORDER BY turn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS [Total Weight]
	FROM #Queue
)t
WHERE t.[Total Weight] <= 1000
ORDER BY t.turn DESC

-- 1321. Restaurant Growth
Create table #Customer (customer_id int, name varchar(20), visited_on date, amount int)
Truncate table #Customer
insert into #Customer (customer_id, name, visited_on, amount) values ('1', 'Jhon', '2019-01-01', '100')
insert into #Customer (customer_id, name, visited_on, amount) values ('2', 'Daniel', '2019-01-02', '110')
insert into #Customer (customer_id, name, visited_on, amount) values ('3', 'Jade', '2019-01-03', '120')
insert into #Customer (customer_id, name, visited_on, amount) values ('4', 'Khaled', '2019-01-04', '130')
insert into #Customer (customer_id, name, visited_on, amount) values ('5', 'Winston', '2019-01-05', '110')
insert into #Customer (customer_id, name, visited_on, amount) values ('6', 'Elvis', '2019-01-06', '140')
insert into #Customer (customer_id, name, visited_on, amount) values ('7', 'Anna', '2019-01-07', '150')
insert into #Customer (customer_id, name, visited_on, amount) values ('8', 'Maria', '2019-01-08', '80')
insert into #Customer (customer_id, name, visited_on, amount) values ('9', 'Jaze', '2019-01-09', '110')
insert into #Customer (customer_id, name, visited_on, amount) values ('1', 'Jhon', '2019-01-10', '130')
insert into #Customer (customer_id, name, visited_on, amount) values ('3', 'Jade', '2019-01-10', '150')

SELECT
	m.visited_on,
	m.amount,
	m.average_amount
FROM (
		SELECT
		t.visited_on,
		SUM(t.TotalSalesPerDay) OVER(ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS amount,
		CAST(ROUND(CAST(SUM(t.TotalSalesPerDay) OVER(ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS DECIMAL(10,2)) / 7, 2) AS DECIMAL(10, 2)) AS average_amount,
		DENSE_RANK() OVER(ORDER BY visited_on) AS dr
	FROM (
		SELECT
			*,
			SUM(amount) OVER(PARTITION BY visited_on) AS TotalSalesPerDay,
			ROW_NUMBER() OVER(PARTITION BY visited_on ORDER BY visited_on) AS rn
		FROM #Customer
	)t
	WHERE t.rn = 1
)m
WHERE m.dr > 6