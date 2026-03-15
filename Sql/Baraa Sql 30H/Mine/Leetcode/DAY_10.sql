-- DAY9
-- 585. Investments in 2016
Create Table #Insurance (pid int, tiv_2015 float, tiv_2016 float, lat float, lon float)
GO
Truncate table #Insurance
GO
insert into #Insurance (pid, tiv_2015, tiv_2016, lat, lon) values ('1', '10', '5', '10', '10')
insert into #Insurance (pid, tiv_2015, tiv_2016, lat, lon) values ('2', '20', '20', '20', '20')
insert into #Insurance (pid, tiv_2015, tiv_2016, lat, lon) values ('3', '10', '30', '20', '20')
insert into #Insurance (pid, tiv_2015, tiv_2016, lat, lon) values ('4', '10', '40', '40', '40')

-- 1096 ms
SELECT
	CAST(ROUND(SUM(tiv_2016), 2) AS DECIMAL(10,2)) AS tiv_2016
FROM (
	SELECT
		tiv_2016,
		CASE WHEN tiv_2015 IN (SELECT tiv_2015 FROM #Insurance i2 WHERE i2.pid != i1.pid) THEN 1
		END as isCounted1,
		CASE WHEN CONCAT(i1.lat, '-', i1.lon) NOT IN (SELECT CONCAT(i2.lat, '-', i2.lon) FROM #Insurance i2 WHERE i2.pid != i1.pid) THEN 1
		END as isCounted2
	FROM #Insurance i1
)t
WHERE t.isCounted1 = 1 AND t.isCounted2 = 1

-- 534 ms
SELECT
	CAST(ROUND(SUM(tiv_2016), 2) AS DECIMAL(10,2)) AS tiv_2016
FROM(
	SELECT
		*,
	COUNT(*) OVER(PARTITION BY lat, lon) AS latLon,
	COUNT(*) OVER(PARTITION BY tiv_2015) AS ct_2015
	FROM #Insurance
)t
WHERE t.latLon = 1 AND t.ct_2015 > 1

-- 602. Friend Requests II: Who Has the Most Friends
Create table #RequestAccepted (requester_id int not null, accepter_id int null, accept_date date null)
GO
Truncate table #RequestAccepted
GO
insert into #RequestAccepted (requester_id, accepter_id, accept_date) values ('1', '2', '2016/06/03')
insert into #RequestAccepted (requester_id, accepter_id, accept_date) values ('1', '3', '2016/06/08')
insert into #RequestAccepted (requester_id, accepter_id, accept_date) values ('2', '3', '2016/06/08')
insert into #RequestAccepted (requester_id, accepter_id, accept_date) values ('3', '4', '2016/06/09')

WITH CTE_All_Ids AS 
(
	SELECT
		requester_id AS ids
	FROM #RequestAccepted
	UNION
	SELECT 
		accepter_id
	FROM #RequestAccepted
), CTE_With_Friends AS
(
	SELECT
		cai.ids,
		(SELECT count(*) FROM #RequestAccepted r1 WHERE r1.accepter_id = cai.ids OR r1.requester_id = cai.ids) AS friends
	FROM CTE_All_Ids cai
)
SELECT
	ids AS id,
	friends AS num
FROM CTE_With_Friends
WHERE friends = (SELECT MAX(friends) FROM CTE_With_Friends)


-- 608. Tree Node
Create table #Tree (id int, p_id int)
GO
Truncate table #Tree
GO
insert into #Tree (id, p_id) values ('1', NULL)
insert into #Tree (id, p_id) values ('2', '1')
insert into #Tree (id, p_id) values ('3', '1')
insert into #Tree (id, p_id) values ('4', '2')
insert into #Tree (id, p_id) values ('5', '2')

SELECT
	id,
	CASE 
		WHEN p_id IS NULL THEN 'Root'
		WHEN id IN (SELECT p_id FROM #Tree) THEN 'Inner'
		ELSE 'Leaf'
	END AS type
FROM #Tree