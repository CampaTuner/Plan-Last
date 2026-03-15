-- =========================================================
-- DAY6: Consecutive Login Streak (Recursive CTE)
-- =========================================================
-- Table: logins
CREATE TABLE logins (
    user_id INT,
    login_date DATE
);

TRUNCATE TABLE logins;

INSERT INTO logins VALUES
(1,'2025-01-01'),
(1,'2025-01-02'),
(1,'2025-01-03'),
(1,'2025-01-05'),
(2,'2025-02-10'),
(2,'2025-02-11'),
(2,'2025-02-12'),
(3,'2025-03-01');

-- Question:
-- Find all users who have logged in for 3 or more consecutive days.



-- =========================================================
-- DAY7: Employee Manager Chain Depth (Recursive CTE)
-- =========================================================
-- Table: employees
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    manager_id INT
);

TRUNCATE TABLE employees;

INSERT INTO employees VALUES
(1,'CEO',NULL),
(2,'ManagerA',1),
(3,'ManagerB',1),
(4,'Dev1',2),
(5,'Dev2',4),
(6,'Intern',5);

-- Question:
-- Display each employee with their hierarchy level
-- (CEO = Level 1, Manager = Level 2, etc.)



-- =========================================================
-- DAY8: Split Sentence Word by Word (Recursive CTE)
-- =========================================================
-- Table: sentences
CREATE TABLE sentences (
    id INT,
    text VARCHAR(255)
);

TRUNCATE TABLE sentences;

INSERT INTO sentences VALUES
(1,'SQL is powerful'),
(2,'Recursive CTE is tricky'),
(3,'Leetcode database problems are fun');

-- Question:
-- Split each sentence into separate words and return:

-- id | word
-- 1  | SQL
-- 1  | is
-- 1  | powerful
-- ...



-- =========================================================
-- DAY9: Generate Missing Dates Between Start and End (Recursive CTE)
-- =========================================================
-- Table: events
CREATE TABLE events (
    event_id INT,
    start_date DATE,
    end_date DATE
);

TRUNCATE TABLE events;

INSERT INTO events VALUES
(1,'2025-01-01','2025-01-05'),
(2,'2025-02-10','2025-02-12'),
(3,'2025-03-20','2025-03-22');

-- Question:
-- Expand each event into all dates between start_date and end_date.

-- Expected Output:
-- event_id | event_date
-- 1        | 2025-01-01
-- 1        | 2025-01-02
-- ...



-- =========================================================
-- DAY10: Capitalize After Multiple Delimiters (Hard Recursive CTE)
-- =========================================================
-- Table: titles
CREATE TABLE titles (
    id INT,
    title_text VARCHAR(255)
);

TRUNCATE TABLE titles;

INSERT INTO titles VALUES
(1,'hello-world_of sql'),
(2,'data-science_and-ai'),
(3,'full-stack_devops-engineer');

-- Question:
-- Capitalize the first letter of each word after these delimiters:
-- 1. Space " "
-- 2. Dash "-"
-- 3. Underscore "_"

-- Expected Output:
-- id | ConvertedText
-- 1  | Hello-World_Of Sql
-- 2  | Data-Science_And-Ai
-- 3  | Full-Stack_Devops-Engineer


-- =========================================================
-- DAY11: Folder Path Builder (Very Hard Recursive CTE)
-- =========================================================
-- Table: folders

CREATE TABLE folders (
    id INT,
    folder_name VARCHAR(50),
    parent_id INT
);

TRUNCATE TABLE folders;

INSERT INTO folders VALUES
(1,'Root',NULL),
(2,'Documents',1),
(3,'Projects',2),
(4,'EcoSudhra',3),
(5,'MERN',3),
(6,'SQL_Practice',2),
(7,'LeetCode',6);

-- Question:
-- Each folder can have a parent folder.
-- Build the full folder path for every folder.

-- Expected Output:
-- id | folder_name   | full_path
-- 1  | Root          | Root
-- 2  | Documents     | Root/Documents
-- 3  | Projects      | Root/Documents/Projects
-- 4  | EcoSudhra     | Root/Documents/Projects/EcoSudhra
-- 5  | MERN          | Root/Documents/Projects/MERN
-- 6  | SQL_Practice  | Root/Documents/SQL_Practice
-- 7  | LeetCode      | Root/Documents/SQL_Practice/LeetCode

-- Note:
-- Solve this using Recursive CTE (Hierarchy + Path Building).
