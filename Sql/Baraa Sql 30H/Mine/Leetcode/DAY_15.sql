-- DAY15
-- 1934. Confirmation Rate
Create table #Signups (user_id int, time_stamp datetime)
Create table #Confirmations (user_id int, time_stamp datetime,action VARCHAR(20) CHECK (action IN ('confirmed', 'timeout')))
Truncate table #Signups
insert into #Signups (user_id, time_stamp) values ('3', '2020-03-21 10:16:13')
insert into #Signups (user_id, time_stamp) values ('7', '2020-01-04 13:57:59')
insert into #Signups (user_id, time_stamp) values ('2', '2020-07-29 23:09:44')
insert into #Signups (user_id, time_stamp) values ('6', '2020-12-09 10:39:37')
Truncate table #Confirmations
insert into #Confirmations (user_id, time_stamp, action) values ('3', '2021-01-06 03:30:46', 'timeout')
insert into #Confirmations (user_id, time_stamp, action) values ('3', '2021-07-14 14:00:00', 'timeout')
insert into #Confirmations (user_id, time_stamp, action) values ('7', '2021-06-12 11:57:29', 'confirmed')
insert into #Confirmations (user_id, time_stamp, action) values ('7', '2021-06-13 12:58:28', 'confirmed')
insert into #Confirmations (user_id, time_stamp, action) values ('7', '2021-06-14 13:59:27', 'confirmed')
insert into #Confirmations (user_id, time_stamp, action) values ('2', '2021-01-22 00:00:00', 'confirmed')
insert into #Confirmations (user_id, time_stamp, action) values ('2', '2021-02-28 23:59:59', 'timeout')

SELECT
	S.user_id,
	CAST(
	COALESCE(
	CAST(
	COUNT(
		CASE 
			WHEN C.action = 'confirmed' THEN 1
		END
		) AS DECIMAL(10, 2)) / NULLIF(COUNT(C.action), 0 ), 0.00)AS DECIMAL(10,2))
	AS confirmation_rate
FROM #Signups AS S
LEFT JOIN #Confirmations AS C
ON S.user_id = C.user_id
GROUP BY S.user_id


-- 3220. Odd and Even Transactions
Create table #transactions ( transaction_id int, amount int, transaction_date date)
Truncate table #transactions
insert into #transactions (transaction_id, amount, transaction_date) values ('1', '150', '2024-07-01')
insert into #transactions (transaction_id, amount, transaction_date) values ('2', '200', '2024-07-01')
insert into #transactions (transaction_id, amount, transaction_date) values ('3', '75', '2024-07-01')
insert into #transactions (transaction_id, amount, transaction_date) values ('4', '300', '2024-07-02')
insert into #transactions (transaction_id, amount, transaction_date) values ('5', '50', '2024-07-02')
insert into #transactions (transaction_id, amount, transaction_date) values ('6', '120', '2024-07-03')


SELECT
	transaction_date,
	COALESCE(
		SUM(
			CASE 
				WHEN amount%2 != 0 THEN amount
			END
		   )
	, 0) AS odd_sum,
	COALESCE(
		SUM(
			CASE 
				WHEN amount%2 = 0 OR amount = 1 THEN amount
			END
		  )
	, 0)AS even_sum
FROM #transactions
GROUP BY transaction_date


-- 3421. Find Students Who Improved
CREATE TABLE #Scores (
    student_id INT,
    subject VARCHAR(50),
    score INT,
    exam_date VARCHAR(10)
)
Truncate table #Scores
insert into #Scores (student_id, subject, score, exam_date) values ('101', 'Math', '70', '2023-01-15')
insert into #Scores (student_id, subject, score, exam_date) values ('101', 'Math', '85', '2023-02-15')
insert into #Scores (student_id, subject, score, exam_date) values ('101', 'Physics', '65', '2023-01-15')
insert into #Scores (student_id, subject, score, exam_date) values ('101', 'Physics', '60', '2023-02-15')
insert into #Scores (student_id, subject, score, exam_date) values ('102', 'Math', '80', '2023-01-15')
insert into #Scores (student_id, subject, score, exam_date) values ('102', 'Math', '85', '2023-02-15')
insert into #Scores (student_id, subject, score, exam_date) values ('103', 'Math', '90', '2023-01-15')
insert into #Scores (student_id, subject, score, exam_date) values ('104', 'Physics', '75', '2023-01-15')
insert into #Scores (student_id, subject, score, exam_date) values ('104', 'Physics', '85', '2023-02-15')



	SELECT
		student_id,
		subject,
		first_score,
		latest_score
	FROM (
		SELECT
			*,
			ROW_NUMBER() OVER(PARTITION BY student_id, subject ORDER BY exam_date) AS rn,
			FIRST_VALUE(score) OVER(
				PARTITION BY student_id, subject
				ORDER BY exam_date
			) AS first_score,

			LAST_VALUE(score) OVER(
				PARTITION BY student_id, subject
				ORDER BY exam_date
				ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
			) AS latest_score
		FROM #Scores
	)t
	WHERE t.rn = 1 AND latest_score - first_score > 0