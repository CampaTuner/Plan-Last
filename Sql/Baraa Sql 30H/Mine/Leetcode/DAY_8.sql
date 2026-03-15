-- 176. Second Highest Salary
Create table #Employee (id int, salary int)
Truncate table #Employee
insert into #Employee (id, salary) values ('1', '100')
insert into #Employee (id, salary) values ('2', '200')
insert into #Employee (id, salary) values ('3', '300')

SELECT
	MAX(salary) AS SecondHighestSalary 
FROM #Employee
WHERE salary < (SELECT MAX(salary) FROM #Employee)

-- 177. Nth Highest Salary

Create table Employee (Id int, Salary int)
Truncate table Employee
insert into Employee (id, salary) values ('1', '100')
insert into Employee (id, salary) values ('2', '200')
insert into Employee (id, salary) values ('3', '300')
insert into Employee (id, salary) values ('4', '300')

ALTER FUNCTION getNthHighestSalary(@N INT) RETURNS INT AS
BEGIN
    RETURN (
        SELECT
            t.Salary
        FROM (
            SELECT
                 Salary,
                 RANK() OVER(ORDER BY Salary DESC) AS rn
            FROM Employee
            GROUP BY Salary
        )t
        WHERE rn = @N
    );
END

DECLARE @n AS INT = 2
SELECT dbo.getNthHighestSalary(@n)

-- 178. Rank Scores

DROP TABLE #Scores
Create table #Scores (id int, score DECIMAL(3,2))
Truncate table #Scores
insert into #Scores (id, score) values ('1', '3.5')
insert into #Scores (id, score) values ('2', '3.65')
insert into #Scores (id, score) values ('3', '4.0')
insert into #Scores (id, score) values ('4', '3.85')
insert into #Scores (id, score) values ('5', '4.0')
insert into #Scores (id, score) values ('6', '3.65')


SELECT
    score,
    DENSE_RANK() OVER(ORDER BY score DESC) AS Rank
FROM #Scores


-- 180. Consecutive Numbers

Create table #Logs (id int, num int)
Truncate table #Logs
insert into #Logs (id, num) values ('1', '1')
insert into #Logs (id, num) values ('2', '1')
insert into #Logs (id, num) values ('3', '1')
insert into #Logs (id, num) values ('4', '2')
insert into #Logs (id, num) values ('5', '1')
insert into #Logs (id, num) values ('6', '2')
insert into #Logs (id, num) values ('7', '2')

SELECT
    num AS ConsecutiveNums
FROM
    (
    SELECT
        *,
        LEAD(num, 1) OVER (ORDER BY id) AS secondNmber,
        LEAD(num, 2) OVER (ORDER BY id) AS ThirdNumber
    FROM #Logs
)t
WHERE t.num = t.secondNmber 
      AND t.num = t.ThirdNumber


-- 570. Managers with at Least 5 Direct Reports
Create table #Employee (id int, name varchar(255), department varchar(255), managerId int)
Truncate table #Employee

insert into #Employee (id, name, department, managerId) values ('101', 'John', 'A', NULL)
insert into #Employee (id, name, department, managerId) values ('102', 'Dan', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('103', 'James', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('104', 'Amy', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('105', 'Anne', 'A', '101')
insert into #Employee (id, name, department, managerId) values ('106', 'Ron', 'B', '101')

INSERT INTO #Employee (id, name, department, managerId)
VALUES
(101, NULL, 'A', NULL),
(102, NULL, 'A', 101),
(103, NULL, 'A', 101),
(104, NULL, 'A', 101),
(105, NULL, 'A', 101),
(106, NULL, 'B', 101);


WITH CTE_Managers AS
(
    SELECT
        e.id,
        e.name,
        e.managerId,
        CASE
            WHEN e.managerId IS NULL THEN 'Self'
            ELSE COALESCE(m.name , 'null')
            END
        AS manager
    FROM #Employee AS e
    LEFT JOIN #Employee AS m
    on e.managerId = m.id
), CTE_Manager_Ids AS
(
    SELECT
        managerId
    FROM CTE_Managers
    WHERE manager != 'Self'
    GROUP BY managerId
    HAVING COUNT(*) >= 5
)

SELECT
    name
FROM #Employee 
WHERE id IN (SELECT managerID FROM CTE_Manager_Ids)

