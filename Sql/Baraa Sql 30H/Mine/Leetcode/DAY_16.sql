-- DAY 16
-- 3475. DNA Pattern Recognition 
CREATE TABLE #Samples (
    sample_id INT,
    dna_sequence VARCHAR(255),
    species VARCHAR(100)
)
Truncate table #Samples
insert into #Samples (sample_id, dna_sequence, species) values ('1', 'ATGCTAGCTAGCTAA', 'Human')
insert into #Samples (sample_id, dna_sequence, species) values ('2', 'GGGTCAATCATC', 'Human')
insert into #Samples (sample_id, dna_sequence, species) values ('3', 'ATATATCGTAGCTA', 'Human')
insert into #Samples (sample_id, dna_sequence, species) values ('4', 'ATGGGGTCATCATAA', 'Mouse')
insert into #Samples (sample_id, dna_sequence, species) values ('5', 'TCAGTCAGTCAG', 'Mouse')
insert into #Samples (sample_id, dna_sequence, species) values ('6', 'ATATCGCGCTAG', 'Zebrafish')
insert into #Samples (sample_id, dna_sequence, species) values ('7', 'CGTATGCGTCGTA', 'Zebrafish')

SELECT
    *,
    COUNT(
          CASE 
            WHEN LEFT(dna_sequence, 3) = 'ATG' THEN 1
            END
         ) OVER( PARTITION BY sample_id ORDER BY species) AS has_start,
    COUNT(
          CASE 
            WHEN RIGHT(dna_sequence, 3) = 'TAA' OR RIGHT(dna_sequence, 3) = 'TAG' OR RIGHT(dna_sequence, 3) = 'TGA'  THEN 1
            END
         ) OVER( PARTITION BY sample_id ORDER BY species) AS has_stop,
    COUNT(
          CASE 
            WHEN dna_sequence LIKE '%ATAT%' THEN 1
            END
         ) OVER( PARTITION BY sample_id ORDER BY species) AS has_atat,
     COUNT(
          CASE 
            WHEN dna_sequence LIKE '%GGG%' THEN 1
            END
         ) OVER( PARTITION BY sample_id ORDER BY species)  AS has_ggg
FROM #Samples



-- 3497. Analyze Subscription Conversion
CREATE TABLE #UserActivity (
    user_id INT,
    activity_date DATE,
    activity_type VARCHAR(20),
    activity_duration INT
)
Truncate table #UserActivity
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('1', '2023-01-01', 'free_trial', '45')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('1', '2023-01-02', 'free_trial', '30')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('1', '2023-01-05', 'free_trial', '60')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('1', '2023-01-10', 'paid', '75')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('1', '2023-01-12', 'paid', '90')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('1', '2023-01-15', 'paid', '65')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('2', '2023-02-01', 'free_trial', '55')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('2', '2023-02-03', 'free_trial', '25')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('2', '2023-02-07', 'free_trial', '50')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('2', '2023-02-10', 'cancelled', '0')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('3', '2023-03-05', 'free_trial', '70')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('3', '2023-03-06', 'free_trial', '60')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('3', '2023-03-08', 'free_trial', '80')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('3', '2023-03-12', 'paid', '50')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('3', '2023-03-15', 'paid', '55')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('3', '2023-03-20', 'paid', '85')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('4', '2023-04-01', 'free_trial', '40')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('4', '2023-04-03', 'free_trial', '35')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('4', '2023-04-05', 'paid', '45')
insert into #UserActivity (user_id, activity_date, activity_type, activity_duration) values ('4', '2023-04-07', 'cancelled', '0')

SELECT
    user_id,
    CAST(
    ROUND(
        CAST(
            SUM(
            CASE 
                WHEN activity_type = 'free_trial' THEN activity_duration
            END
           )
        AS DECIMAL(10, 2))
    /
    COUNT(
        CASE 
            WHEN activity_type = 'free_trial' THEN activity_duration
        END
       )
    , 2)
    AS DECIMAL(10, 2))
    AS trial_avg_duration,
    CAST(
    ROUND(
        CAST(
            SUM(
            CASE 
                WHEN activity_type = 'paid' THEN activity_duration
            END
           )
        AS DECIMAL(10, 2))
    
    /
    COUNT(
        CASE 
            WHEN activity_type = 'paid' THEN activity_duration
        END
       )
    , 2)
    AS DECIMAL(10, 2))
    AS paid_avg_duration
FROM #UserActivity
WHERE user_id IN (SELECT user_id FROM #UserActivity WHERE  activity_type = 'paid' GROUP BY user_id)
GROUP BY user_id
ORDER BY user_id

-- 3521. Find Product Recommendation Pairs
CREATE TABLE #ProductPurchases (
    user_id INT,
    product_id INT,
    quantity INT
)
CREATE TABLE  #ProductInfo (
    product_id INT,
    category VARCHAR(100),
    price DECIMAL(10, 2)
)
Truncate table #ProductPurchases
insert into #ProductPurchases (user_id, product_id, quantity) values ('1', '101', '2')
insert into #ProductPurchases (user_id, product_id, quantity) values ('1', '102', '1')
insert into #ProductPurchases (user_id, product_id, quantity) values ('1', '103', '3')
insert into #ProductPurchases (user_id, product_id, quantity) values ('2', '101', '1')
insert into #ProductPurchases (user_id, product_id, quantity) values ('2', '102', '5')
insert into #ProductPurchases (user_id, product_id, quantity) values ('2', '104', '1')
insert into #ProductPurchases (user_id, product_id, quantity) values ('3', '101', '2')
insert into #ProductPurchases (user_id, product_id, quantity) values ('3', '103', '1')
insert into #ProductPurchases (user_id, product_id, quantity) values ('3', '105', '4')
insert into #ProductPurchases (user_id, product_id, quantity) values ('4', '101', '1')
insert into #ProductPurchases (user_id, product_id, quantity) values ('4', '102', '1')
insert into #ProductPurchases (user_id, product_id, quantity) values ('4', '103', '2')
insert into #ProductPurchases (user_id, product_id, quantity) values ('4', '104', '3')
insert into #ProductPurchases (user_id, product_id, quantity) values ('5', '102', '2')
insert into #ProductPurchases (user_id, product_id, quantity) values ('5', '104', '1')
Truncate table #ProductInfo
insert into #ProductInfo (product_id, category, price) values ('101', 'Electronics', '100')
insert into #ProductInfo (product_id, category, price) values ('102', 'Books', '20')
insert into #ProductInfo (product_id, category, price) values ('103', 'Clothing', '35')
insert into #ProductInfo (product_id, category, price) values ('104', 'Kitchen', '50')
insert into #ProductInfo (product_id, category, price) values ('105', 'Sports', '75')

WITH CTE_Product_Ids AS (
    SELECT product_id
    FROM #ProductPurchases
    GROUP BY product_id
),

CTE_Cross_Products AS (
    SELECT 
        A.product_id AS product1,
        B.product_id AS product2
    FROM CTE_Product_Ids A
    JOIN CTE_Product_Ids B
      ON A.product_id < B.product_id   -- removes duplicates
),

CTE_p1_p2_name AS (
    SELECT
        ccp.product1,
        ccp.product2,
        p1.category AS product1Cat,
        p2.category AS product2Cat
    FROM CTE_Cross_Products ccp
    LEFT JOIN #ProductInfo p1
        ON ccp.product1 = p1.product_id
    LEFT JOIN #ProductInfo p2
        ON ccp.product2 = p2.product_id
)

SELECT 
    cppn.product1 AS product1_id ,
    cppn.product2 AS product2_id ,
    cppn.product1Cat AS product1_category ,
    cppn.product2Cat AS product2_category ,
    COUNT(DISTINCT pp1.user_id) AS customer_count  
FROM CTE_p1_p2_name cppn

JOIN #ProductPurchases pp1
    ON cppn.product1 = pp1.product_id

JOIN #ProductPurchases pp2
    ON cppn.product2 = pp2.product_id
   AND pp1.user_id = pp2.user_id   -- SAME USER bought both

GROUP BY 
    cppn.product1,
    cppn.product2,
    cppn.product1Cat,
    cppn.product2Cat
HAVING COUNT(DISTINCT pp1.user_id) >= 3
ORDER BY 
    COUNT(DISTINCT pp1.user_id) DESC,
    cppn.product1 ASC,
    cppn.product2 ASC;
