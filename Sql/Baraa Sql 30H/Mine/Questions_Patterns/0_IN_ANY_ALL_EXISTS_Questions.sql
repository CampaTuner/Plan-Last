-- ===================== TABLE CREATION =====================
CREATE DATABASE Practice

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price INT,
    Category VARCHAR(30)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT
);

-- ===================== SAMPLE DATA =====================

INSERT INTO Customers VALUES
(1, 'Amit'),
(2, 'Riya'),
(3, 'John'),
(4, 'Neha');

INSERT INTO Products VALUES
(101, 'Mouse', 15, 'Electronics'),
(102, 'Keyboard', 25, 'Electronics'),
(103, 'Pen', 5, 'Stationery'),
(104, 'Notebook', 10, 'Stationery'),
(105, 'Headphone', 60, 'Electronics');

INSERT INTO Orders VALUES
(1, 1, 101, 2),
(2, 1, 102, 1),
(3, 2, 105, 1),
(4, 3, 103, 5);

-- ===================== PRACTICE QUESTIONS =====================
USE Practice
-- Q1. Display all products whose price is IN the list of prices of products belonging to the 'Electronics' category.

-- Q2. Find all customers who have placed at least one order using EXISTS.

-- Q3. Display products whose price is greater than ANY product priced below 20.

-- Q4. Display products whose price is greater than ALL products priced below 20.

-- Q5. Display customers whose CustomerID is NOT IN the list of customers who have placed any orders.

-- Q6. Using EXISTS, display customers who have NOT placed any orders.

-- Q7. Display products that have at least one order using EXISTS.

-- Q8. Display customers who ordered ANY product priced above 50.

-- Q9. Display customers who ordered ALL products priced below 20.

-- Q10. Display products whose price is IN the list of prices of products that have been ordered.

