CREATE TABLE #Employees (
    employee_id INT,
    employee_name VARCHAR(100),
    manager_id INT,
    salary INT,
    department VARCHAR(50)
)
GO
Truncate table #Employees
GO
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('1', 'Alice', NULL, '12000', 'Executive')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('2', 'Bob', '1', '10000', 'Sales')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('3', 'Charlie', '1', '10000', 'Engineering')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('4', 'David', '2', '7500', 'Sales')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('5', 'Eva', '2', '7500', 'Sales')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('6', 'Frank', '3', '9000', 'Engineering')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('7', 'Grace', '3', '8500', 'Engineering')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('8', 'Hank', '4', '6000', 'Sales')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('9', 'Ivy', '6', '7000', 'Engineering')
insert into #Employees (employee_id, employee_name, manager_id, salary, department) values ('10', 'Judy', '6', '7000', 'Engineering')



WITH CTE_Employee_Hierarchy AS (
    SELECT 
        employee_id,
        employee_name,
        manager_id,
        1 AS level
    FROM #Employees
    WHERE manager_id IS NULL
    UNION ALL
    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id,
        level + 1
    FROM #Employees AS e
    INNER JOIN CTE_Employee_Hierarchy AS m
    ON e.manager_id = m.employee_id
)
SELECT * FROM CTE_Employee_Hierarchy


WITH CTE_Emp_Hier AS (
    
    SELECT
        employee_id AS manager_id,
        employee_id AS employee_id
    FROM #Employees
    UNION ALL
    SELECT
        h.manager_id,
        e.employee_id
    FROM #Employees AS e
    INNER JOIN CTE_Emp_Hier AS h
    ON  h.manager_id = e.manager_id
)

SELECT * FROM CTE_Emp_Hier







