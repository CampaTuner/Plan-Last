USE leetcode

-- DAY3
-- 610. Triangle Judgement
Create table Triangle (x int, y int, z int)
Truncate table Triangle
insert into Triangle (x, y, z) values ('13', '15', '30')
insert into Triangle (x, y, z) values ('10', '20', '15')
SELECT 
	*,
	CASE WHEN x+y>z AND y+z>x AND x+z>y THEN 'Yes'
		 ELSE 'No'
	END AS triangle
FROM Triangle


-- 619. Biggest Single Number
Create table MyNumbers (num int)
Truncate table MyNumbers
insert into MyNumbers (num) values ('8')
insert into MyNumbers (num) values ('8')
insert into MyNumbers (num) values ('3')
insert into MyNumbers (num) values ('3')
insert into MyNumbers (num) values ('1')
insert into MyNumbers (num) values ('4')
insert into MyNumbers (num) values ('5')
insert into MyNumbers (num) values ('6')

SELECT 
	MAX(t.num) AS num
FROM (
	SELECT 
		num 
	FROM MyNumbers 
	GROUP BY num 
	HAVING COUNT(num) = 1
) t

-- 620. Not Boring Movies
Create table  cinema (id int, movie varchar(255), description varchar(255), rating FLOAT)
Truncate table cinema
insert into cinema (id, movie, description, rating) values ('1', 'War', 'great 3D', '8.9')
insert into cinema (id, movie, description, rating) values ('2', 'Science', 'fiction', '8.5')
insert into cinema (id, movie, description, rating) values ('3', 'irish', 'boring', '6.2')
insert into cinema (id, movie, description, rating) values ('4', 'Ice song', 'Fantacy', '8.6')
insert into cinema (id, movie, description, rating) values ('5', 'House card', 'Interesting','9.1')

SELECT
	*
FROM cinema AS c1
WHERE EXISTS
	(
		SELECT 1
		FROM cinema AS c2
		WHERE 
			description != 'boring'
			AND c1.id % 2 != 0
			AND c1.id = c2.id
	)
ORDER BY rating DESC
