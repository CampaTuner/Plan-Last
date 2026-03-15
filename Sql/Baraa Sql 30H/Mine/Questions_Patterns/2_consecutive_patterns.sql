-- Q1. Human Traffic of Stadium
-- Find all records that are part of 3 or more consecutive ids
-- where people >= 100.

CREATE TABLE Stadium (
    id INT,
    visit_date DATE,
    people INT
);

INSERT INTO Stadium VALUES
(1, '2017-01-01', 10),
(2, '2017-01-02', 120),
(3, '2017-01-03', 130),
(4, '2017-01-04', 140),
(5, '2017-01-05', 50),
(6, '2017-01-06', 150),
(7, '2017-01-07', 160),
(8, '2017-01-08', 170);




-- Q2. Consecutive User Logins
-- Find users who logged in for at least 3 consecutive days.

CREATE TABLE Logins (
    user_id INT,
    login_date DATE
);

INSERT INTO Logins VALUES
(1, '2024-01-01'),
(1, '2024-01-02'),
(1, '2024-01-03'),
(1, '2024-01-05'),
(2, '2024-01-01'),
(2, '2024-01-03'),
(2, '2024-01-04'),
(2, '2024-01-05');



-- Q3. Failed Transactions Streak
-- Display all transactions that belong to a streak of 3 or more
-- consecutive failed transactions.

CREATE TABLE Transactions (
    txn_id INT,
    txn_date DATE,
    status VARCHAR(20)
);

INSERT INTO Transactions VALUES
(1, '2024-02-01', 'success'),
(2, '2024-02-02', 'failed'),
(3, '2024-02-03', 'failed'),
(4, '2024-02-04', 'failed'),
(5, '2024-02-05', 'success'),
(6, '2024-02-06', 'failed'),
(7, '2024-02-07', 'failed');




-- Q4. Hot Weather Streak
-- Return all days where temperature was above 30
-- for at least 3 consecutive days.

CREATE TABLE Weather (
    id INT,
    record_date DATE,
    temperature INT
);

INSERT INTO Weather VALUES
(1, '2024-03-01', 25),
(2, '2024-03-02', 32),
(3, '2024-03-03', 35),
(4, '2024-03-04', 33),
(5, '2024-03-05', 20),
(6, '2024-03-06', 31),
(7, '2024-03-07', 34),
(8, '2024-03-08', 36);




-- Q5. Product Stockout Streak
-- Find products that had stock = 0 for at least 3 consecutive days.

CREATE TABLE Inventory (
    id INT,
    product_id INT,
    day DATE,
    stock INT
);

INSERT INTO Inventory VALUES
(1, 101, '2024-04-01', 5),
(2, 101, '2024-04-02', 0),
(3, 101, '2024-04-03', 0),
(4, 101, '2024-04-04', 0),
(5, 101, '2024-04-05', 3),
(6, 102, '2024-04-01', 0),
(7, 102, '2024-04-02', 0),
(8, 102, '2024-04-03', 5);


