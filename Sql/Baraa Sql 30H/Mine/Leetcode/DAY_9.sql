USE SalesDB
GO

-- 184. Department Highest Salary --------------------------------------------------------
Create table #Employee (id int, name varchar(255), salary int, departmentId int)
GO
Create table #Department (id int, name varchar(255))
GO
Truncate table #Employee
GO
insert into #Employee (id, name, salary, departmentId) values ('1', 'Joe', '70000', '1')
insert into #Employee (id, name, salary, departmentId) values ('2', 'Jim', '90000', '1')
insert into #Employee (id, name, salary, departmentId) values ('3', 'Henry', '80000', '2')
insert into #Employee (id, name, salary, departmentId) values ('4', 'Sam', '60000', '2')
insert into #Employee (id, name, salary, departmentId) values ('5', 'Max', '90000', '1')
GO
Truncate table #Department
GO
insert into #Department (id, name) values ('1', 'IT')
insert into #Department (id, name) values ('2', 'Sales')
GO


SELECT
	t.Department,
	t.Employee,
	t.Salary
FROM(
	SELECT
		e.id AS EmployeeID,
		e.name AS Employee,
		e.salary AS Salary,
		d.id AS DeptID,
		d.name AS Department,
		RANK() OVER(PARTITION BY d.name ORDER BY salary DESC) AS rn
	FROM #Employee AS e
	LEFT JOIN #Department AS d
	ON e.departmentId = d.id
	)t
WHERE rn = 1

-- 550. Game Play Analysis IV --------------------------------------------------------
Create table #Activity (player_id int, device_id int, event_date date, games_played int)
Truncate table #Activity
insert into #Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-03-01', '5')
insert into #Activity (player_id, device_id, event_date, games_played) values ('1', '2', '2016-03-02', '6')
insert into #Activity (player_id, device_id, event_date, games_played) values ('2', '3', '2017-06-25', '1')
insert into #Activity (player_id, device_id, event_date, games_played) values ('3', '1', '2016-03-02', '0')
insert into #Activity (player_id, device_id, event_date, games_played) values ('3', '4', '2018-07-03', '5')


WITH CTE_Players AS
(
	SELECT
		*,
		DATEDIFF(DAY, t.FirstLogin, t.SecondLogin) AS diff
	FROM(
		SELECT
			player_id,
			event_date AS FirstLogin,
			LEAD(event_date, 1) OVER(PARTITION BY player_id ORDER BY event_date) AS SecondLogin,
			ROW_NUMBER() OVER(PARTITION BY player_id ORDER BY event_date) AS rn
		FROM #Activity
	)t
	WHERE t.rn = 1
)
SELECT 
    ROUND(
        COUNT(*) * 1.0 /
        (SELECT COUNT(*) FROM CTE_Players)
    , 2) AS fraction
FROM CTE_Players
WHERE diff = 1;


-- 570. Managers with at Least 5 Direct Reports ---------------------------------------------
DROP TABLE #Employee
Create table #Employee (id int, name varchar(255), department varchar(255), managerId int)
Truncate table #Employee
insert into #Employee (id, name, department, managerId) values ('101', 'John', 'A', NULL)
insert into #Employee (id, name, department, managerId) values ('102', 'Dan', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('103', 'James', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('104', 'Amy', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('105', 'Anne', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('106', 'Ron', 'B', '101')

SELECT
	*
FROM #Employee
