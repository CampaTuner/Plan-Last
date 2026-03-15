-- DAY7
-- 1174. Immediate Food Delivery II
-- Percentage of immediate orders among customers first orders in the table.
USE leetcode
Create table  #Delivery (delivery_id int, customer_id int, order_date date, customer_pref_delivery_date date)
Truncate table #Delivery

insert into #Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) values ('1', '1', '2019-08-01', '2019-08-02')
insert into #Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) values ('2', '2', '2019-08-02', '2019-08-02')
insert into #Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) values ('3', '1', '2019-08-11', '2019-08-12')
insert into #Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) values ('4', '3', '2019-08-24', '2019-08-24')
insert into #Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) values ('5', '3', '2019-08-21', '2019-08-22')
insert into #Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) values ('6', '2', '2019-08-11', '2019-08-13')
insert into #Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) values ('7', '4', '2019-08-09', '2019-08-09')


WITH CTE_1 AS
(
	SELECT
		*
	FROM (
		SELECT
				*,
				CASE 
					WHEN order_date = customer_pref_delivery_date THEN 'immediate'
						 ELSE 'scheduled'
					END as OrderStatus,
				ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) AS rn
		FROM #Delivery
	)t
	WHERE t.rn = 1
)


SELECT 
    CAST( ROUND( COUNT(*) * 100.0 / (SELECT COUNT(*) FROM CTE_1), 2) AS DECIMAL(10,2)) AS immediate_percentage
FROM CTE_1
WHERE OrderStatus = 'immediate';

-- 173. Immediate Food Delivery I
-- Percentage of immediate orders among ALL orders in the table.
INSERT INTO #Delivery VALUES (1, 1, '2019-08-01', '2019-08-02');
INSERT INTO #Delivery VALUES (2, 5, '2019-08-02', '2019-08-02');
INSERT INTO #Delivery VALUES (3, 1, '2019-08-11', '2019-08-11');
INSERT INTO #Delivery VALUES (4, 3, '2019-08-24', '2019-08-26');
INSERT INTO #Delivery VALUES (5, 4, '2019-08-21', '2019-08-22');
INSERT INTO #Delivery VALUES (6, 2, '2019-08-11', '2019-08-13');

SELECT
	CAST(ROUND(CAST(t.immediateOrders AS DECIMAL(10,2)) * 100 / CAST(t.totalOrders AS DECIMAL(10,2)), 2) AS DECIMAL(10,2)) AS immediate_percentage
FROM(
	SELECT
	*,
	CASE 
		WHEN order_date = customer_pref_delivery_date THEN 'Immediate'
		ELSE 'Scheduled'
	END AS orderStatus,
	ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) AS rn,
	COUNT(*) OVER() AS totalOrders,
	COUNT (
		CASE 
			WHEN order_date = customer_pref_delivery_date THEN 1
		END
		) OVER() AS immediateOrders
	FROM #Delivery
	)t
GROUP BY t.totalOrders, immediateOrders