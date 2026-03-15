USE leetcode

-- DAY4
-- 185. Department Top Three Salaries (Easy)
WITH CTE_Emp_Rank AS
(
	SELECT
		d.name AS Department,
		e.name AS Employee,
		e.salary AS Salary,
		DENSE_RANK() OVER(PARTITION BY d.name ORDER BY e.salary DESC ) AS [RANK]
	FROM Employee AS e
	INNER JOIN Department AS d
	ON e.departmentId = d.id
)

SELECT
	Department,
	Employee,
	Salary
FROM CTE_Emp_Rank
WHERE [RANK] < 4

-- 262. Trips and Users (Easy)
WITH CTE_Cancled AS(
	SELECT 
	request_at,
	COUNT(*) OVER(PARTITION BY request_at) AS totalOrder,
	COUNT(
		CASE WHEN t.status != 'completed' THEN 1 ELSE 0
		END
	) OVER(PARTITION BY request_at ) AS TotalCancled
	FROM Trips AS t
	LEFT JOIN Users AS c
	ON t.client_id = c.users_id
	LEFT JOIN Users AS d
	ON t.driver_id = d.users_id
	WHERE 
		c.banned != 'Yes' 
		AND d.banned != 'Yes' 
		AND request_at BETWEEN '2013-10-01' AND '2013-10-03'
)

SELECT DISTINCT
	request_at AS Day,
	CAST(CAST(TotalCancled AS FLOAT) / CAST(totalOrder AS FLOAT) AS DECIMAL(10,2)) AS [Cancellation Rate]
FROM CTE_Cancled 

-- 601. Human Traffic of Stadium (Easy)
Truncate table Stadium
insert into Stadium (id, visit_date, people) values ('1', '2017-01-01', '10')
insert into Stadium (id, visit_date, people) values ('2', '2017-01-02', '109')
insert into Stadium (id, visit_date, people) values ('3', '2017-01-03', '150')
insert into Stadium (id, visit_date, people) values ('4', '2017-01-04', '99')
insert into Stadium (id, visit_date, people) values ('5', '2017-01-05', '145')
insert into Stadium (id, visit_date, people) values ('6', '2017-01-06', '1455')
insert into Stadium (id, visit_date, people) values ('7', '2017-01-07', '199')
insert into Stadium (id, visit_date, people) values ('8', '2017-01-09', '188')


insert into Stadium (id, visit_date, people) values ('1', '2017-01-01', '10')
insert into Stadium (id, visit_date, people) values ('2', '2017-01-02', '109')
insert into Stadium (id, visit_date, people) values ('3', '2017-01-03', '150')
insert into Stadium (id, visit_date, people) values ('4', '2017-01-04', '100')




WITH CTE_1 AS (
	SELECT
		 *,
		 id - ROW_NUMBER() OVER(ORDER BY id) AS grp,
		 ROW_NUMBER() OVER(ORDER BY id) AS grp2
	FROM Stadium
	WHERE people >= 100
)
, CTE_2 AS(
	SELECT
		grp
	FROM CTE_1
	GROUP BY grp
	HAVING COUNT(grp) >= 3
)

SELECT 
	id,
	visit_date,
	people
FROM CTE_1 
WHERE grp IN (SELECT grp FROM CTE_2)

