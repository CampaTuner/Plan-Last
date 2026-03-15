-- DAY-17

-- 3564. Seasonal Sales Analysis
CREATE TABLE #products (
    product_id INT,
    product_name VARCHAR(255),
    category VARCHAR(50)
)
CREATE TABLE #sales (
    sale_id INT,
    product_id INT,
    sale_date DATE,
    quantity INT,
    price DECIMAL(10, 2)
)
Truncate table #sales
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('1', '1', '2023-01-15', '5', '10.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('2', '2', '2023-01-20', '4', '15.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('3', '3', '2023-03-10', '3', '18.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('4', '4', '2023-04-05', '1', '20.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('5', '1', '2023-05-20', '2', '10.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('6', '2', '2023-06-12', '4', '15.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('7', '5', '2023-06-15', '5', '12.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('8', '3', '2023-07-24', '2', '18.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('9', '4', '2023-08-01', '5', '20.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('10', '5', '2023-09-03', '3', '12.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('11', '1', '2023-09-25', '6', '10.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('12', '2', '2023-11-10', '4', '15.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('13', '3', '2023-12-05', '6', '18.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('14', '4', '2023-12-22', '3', '20.0')
insert into #sales (sale_id, product_id, sale_date, quantity, price) values ('15', '5', '2024-02-14', '2', '12.0')
Truncate table #products
insert into #products (product_id, product_name, category) values ('1', 'Warm Jacket', 'Apparel')
insert into #products (product_id, product_name, category) values ('2', 'Designer Jeans', 'Apparel')
insert into #products (product_id, product_name, category) values ('3', 'Cutting Board', 'Kitchen')
insert into #products (product_id, product_name, category) values ('4', 'Smart Speaker', 'Tech')
insert into #products (product_id, product_name, category) values ('5', 'Yoga Mat', 'Fitness')


WITH CTE_Month_Category AS (

    SELECT
        s.sale_id,
        s.sale_date,
        s.quantity,
        s.price,
        p.product_id,
        p.product_name,
        p.category,
        CASE 
            WHEN FORMAT(s.sale_date, 'MMM') IN ('Dec', 'Jan', 'Feb') THEN 'Winter'
            WHEN FORMAT(s.sale_date, 'MMM') IN ('Mar', 'Apr', 'May') THEN 'Spring'
            WHEN FORMAT(s.sale_date, 'MMM') IN ('Jun', 'Jul', 'Aug') THEN 'Summer'
            ELSE 'Fall'
        END AS month_category
    FROM #sales AS s
    LEFT JOIN #products AS p
    ON s.product_id = p.product_id
)
, CTE_Sales_Rn AS (
    SELECT
        month_category AS season,
        category,
        SUM(quantity) AS total_quantity,
        SUM(price * quantity) AS total_revenue,
        ROW_NUMBER() OVER(PARTITION BY month_category ORDER BY SUM(quantity) DESC, SUM(price * quantity) DESC, category  ASC) AS rn
    FROM CTE_Month_Category
    GROUP BY month_category, category
)
SELECT
    season,
    category,
    total_quantity,
    total_revenue
FROM CTE_Sales_Rn
WHERE rn = 1
ORDER BY season ASC



-- 3580. Find Consistently Improving Employees
CREATE TABLE #employees (
    employee_id INT,
    name VARCHAR(255)
)
CREATE TABLE #performance_reviews (
    review_id INT,
    employee_id INT,
    review_date DATE,
    rating INT
)
Truncate table #employees
insert into #employees (employee_id, name) values ('1', 'Alice Johnson')
insert into #employees (employee_id, name) values ('2', 'Bob Smith')
insert into #employees (employee_id, name) values ('3', 'Carol Davis')
insert into #employees (employee_id, name) values ('4', 'David Wilson')
insert into #employees (employee_id, name) values ('5', 'Emma Brown')
Truncate table #performance_reviews
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('1', '1', '2023-01-15', '2')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('2', '1', '2023-04-15', '3')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('3', '1', '2023-07-15', '4')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('4', '1', '2023-10-15', '5')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('5', '2', '2023-02-01', '3')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('6', '2', '2023-05-01', '2')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('7', '2', '2023-08-01', '4')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('8', '2', '2023-11-01', '5')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('9', '3', '2023-03-10', '1')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('10', '3', '2023-06-10', '2')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('11', '3', '2023-09-10', '3')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('12', '3', '2023-12-10', '4')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('13', '4', '2023-01-20', '4')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('14', '4', '2023-04-20', '4')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('15', '4', '2023-07-20', '4')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('16', '5', '2023-02-15', '3')
insert into #performance_reviews (review_id, employee_id, review_date, rating) values ('17', '5', '2023-05-15', '2')


WITH Last3 AS (
       SELECT
            employee_id,
            review_date,
            rating,

            LAG(rating, 1) OVER(PARTITION BY employee_id ORDER BY review_date) AS prev1,
            LAG(rating, 2) OVER(PARTITION BY employee_id ORDER BY review_date) AS prev2,

            ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY review_date DESC) AS rn
        FROM #performance_reviews
), ImprovingEmployees AS (
    SELECT
        employee_id,
        rating - prev2 AS improvement_score
    FROM Last3
    WHERE rn = 1
      AND prev2 < prev1
      AND prev1 < rating
)

SELECT 
    e.employee_id,
    e.name,
    ie.improvement_score
FROM ImprovingEmployees AS ie
JOIN #employees e
    ON ie.employee_id = e.employee_id
ORDER BY ie.improvement_score DESC,
         e.name ASC;

  


