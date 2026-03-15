-- 3601. Find Drivers with Improved Fuel Efficiency

CREATE TABLE #drivers (
    driver_id INT,
    driver_name VARCHAR(255)
)
CREATE TABLE #trips (
    trip_id INT,
    driver_id INT,
    trip_date DATE,
    distance_km DECIMAL(8, 2),
    fuel_consumed DECIMAL(6, 2)
)
Truncate table #drivers
insert into #drivers (driver_id, driver_name) values ('1', 'Alice Johnson')
insert into #drivers (driver_id, driver_name) values ('2', 'Bob Smith')
insert into #drivers (driver_id, driver_name) values ('3', 'Carol Davis')
insert into #drivers (driver_id, driver_name) values ('4', 'David Wilson')
insert into #drivers (driver_id, driver_name) values ('5', 'Emma Brown')
Truncate table #trips
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('1', '1', '2023-02-15', '120.5', '10.2')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('2', '1', '2023-03-20', '200.0', '16.5')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('3', '1', '2023-08-10', '150.0', '11.0')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('4', '1', '2023-09-25', '180.0', '12.5')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('5', '2', '2023-01-10', '100.0', '9.0')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('6', '2', '2023-04-15', '250.0', '22.0')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('7', '2', '2023-10-05', '200.0', '15.0')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('8', '3', '2023-03-12', '80.0', '8.5')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('9', '3', '2023-05-18', '90.0', '9.2')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('10', '4', '2023-07-22', '160.0', '12.8')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('11', '4', '2023-11-30', '140.0', '11.0')
insert into #trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) values ('12', '5', '2023-02-28', '110.0', '11.5')



WITH CTE_Driver_With_half AS (
    SELECT
        t.trip_id,
        t.driver_id,
        t.trip_date,
        t.distance_km,
        t.fuel_consumed,
        d.driver_name,
        CASE
            WHEN FORMAT(t.trip_date, 'MM') BETWEEN 1 AND 6 THEN 'First'
            WHEN FORMAT(t.trip_date, 'MM') BETWEEN 6 AND 12 THEN 'Second'
        END AS half

    FROM #trips AS t
    LEFT JOIN #drivers AS d
    ON t.driver_id = d.driver_id
)

SELECT
    driver_id,
    driver_name,
    CAST(ROUND(AVG(CASE WHEN half = 'First' THEN distance_km /fuel_consumed END) , 2) AS DECIMAL(10,2)) AS first_half_avg,
    CAST(ROUND(AVG(CASE WHEN half = 'Second' THEN distance_km /fuel_consumed END) , 2) AS DECIMAL(10,2)) AS second_half_avg,
    CAST(ROUND(
        AVG(CASE WHEN half = 'Second' THEN distance_km /fuel_consumed END) 
        - 
        AVG(CASE WHEN half = 'First' THEN distance_km /fuel_consumed END)
    , 2 ) AS DECIMAL(10, 2))
    AS efficiency_improvement
FROM CTE_Driver_With_half AS dwh
GROUP BY driver_id, driver_name
HAVING COUNT(DISTINCT half) = 2 AND 
    AVG(CASE WHEN half = 'First' THEN distance_km /fuel_consumed END) <
    AVG(CASE WHEN half = 'Second' THEN distance_km /fuel_consumed END) 
ORDER BY efficiency_improvement DESC,
         driver_name ASC




-- 3611. Find Overbooked Employees
CREATE TABLE #employees (
    employee_id INT,
    employee_name VARCHAR(255),
    department VARCHAR(100)
)
CREATE TABLE #meetings (
    meeting_id INT,
    employee_id INT,
    meeting_date DATE,
    meeting_type VARCHAR(50),
    duration_hours DECIMAL(4, 2)
)

Truncate table #employees
insert into #employees (employee_id, employee_name, department) values ('1', 'Alice Johnson', 'Engineering')
insert into #employees (employee_id, employee_name, department) values ('2', 'Bob Smith', 'Marketing')
insert into #employees (employee_id, employee_name, department) values ('3', 'Carol Davis', 'Sales')
insert into #employees (employee_id, employee_name, department) values ('4', 'David Wilson', 'Engineering')
insert into #employees (employee_id, employee_name, department) values ('5', 'Emma Brown', 'HR')
Truncate table #meetings
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('1', '1', '2023-06-05', 'Team', '8.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('2', '1', '2023-06-06', 'Client', '6.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('3', '1', '2023-06-07', 'Training', '7.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('4', '1', '2023-06-12', 'Team', '12.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('5', '1', '2023-06-13', 'Client', '9.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('6', '2', '2023-06-05', 'Team', '15.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('7', '2', '2023-06-06', 'Client', '8.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('8', '2', '2023-06-12', 'Training', '10.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('9', '3', '2023-06-05', 'Team', '4.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('10', '3', '2023-06-06', 'Client', '3.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('11', '4', '2023-06-05', 'Team', '25.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('12', '4', '2023-06-19', 'Client', '22.0')
insert into #meetings (meeting_id, employee_id, meeting_date, meeting_type, duration_hours) values ('13', '5', '2023-06-05', 'Training', '2.0')

SELECT
    *
FROM #employees AS e
LEFT JOIN #meetings AS m
ON e.employee_id = m.employee_id

