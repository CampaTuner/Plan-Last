USE MyDatabase

-- ***** DDL (DATA DEFINATION LANGUAGE) - (CREATE | ALTER | DROP | TRUNCATE | RENAME) *****
-- DDL commands never return data
-- its change structure of your database

-- -------------- CREATE --------------
CREATE TABLE persons (
	id INT IDENTITY(1,1) NOT NULL, -- IDENTITY(start, increment)
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Others')),
	phone VARCHAR(15) NOT NULL,

	CONSTRAINT pk_persons PRIMARY KEY (id)
);

-- -------------- ALTER --------------
-- add email in table
ALTER TABLE persons 
ADD email VARCHAR(50) NOT NULL DEFAULT '';

-- remove phone in table
ALTER TABLE persons 
DROP COLUMN email;

-- -------------- DROP --------------
-- delete table person
DROP TABLE persons;

-- -------------- TRUNCATE --------------
-- Delete all data from persons table
TRUNCATE TABLE persons; -- same as "DELETE FROM persons;"

-- -------------- RENAME --------------
-- Rename (Table, Column)
EXEC sp_rename 'people', 'persons';
EXEC sp_rename 'persons.emial', 'email', 'COLUMN';
ALTER DATABASE hello MODIFY NAME =  hello2 -- db rename



-- ***** DML(DATA MANIPULATION LANGUAGE) - (INSERT | UPDATE | DELETE ) *****

-- -------------- INSERT --------------
INSERT INTO customers (first_name, country, score)
VALUES ( 'Anna', 'USA', NULL),
	   ( 'Sam', NULL, 100);

-- Copy data from 'customers' table into 'persons'
INSERT INTO persons (person_name, birth_date, phone)
SELECT 
	first_name,
	NULL,
	'Unknown'
FROM customers;

-- -------------- UPDATE --------------
-- UPDATE - (change the score of customer with ID 6 to 10)
UPDATE persons
SET phone = 'Unknown Phone'; -- set all phone to 'Unknown Phone'

UPDATE customers
SET score = 0
WHERE id = 6;

SELECT * FROM customers;

-- Change the score to 0 of customer with id 7 , update the country to 'UK'
UPDATE customers
SET 
	score = 0 ,
	country = 'UK'
WHERE id = 7;

-- update all customers with a NULL score by setting their score to 0
UPDATE customers
SET score = 0
WHERE score IS NULL;


-- -------------- DELETE --------------
-- Delete customers where id > 5
DELETE FROM persons
WHERE id = 1;

