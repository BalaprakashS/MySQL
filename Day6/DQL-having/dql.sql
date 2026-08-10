-- Task 1 - Create Database (DDL)

CREATE DATABASE CompanyDB;
USE CompanyDB;


-- Task 2 - Create Table (DDL)

CREATE TABLE Employees (id INT PRIMARY KEY, name VARCHAR(100), department VARCHAR(50), salary INT, city VARCHAR(50));


-- Task 3 - Alter Table (DDL)

ALTER TABLE Employees ADD email VARCHAR(100);

ALTER TABLE Employees MODIFY salary DECIMAL(10,2);

ALTER TABLE Employees RENAME COLUMN city TO location;


-- Task 4 - Insert Records (DML)

INSERT INTO Employees VALUES (1,'Bala','Developer',45000,'Chennai','bala@gmail.com'),(2,'Arun','HR',50000,'Bangalore','arun@gmail.com'),(3,'Kumar','Developer',60000,'Chennai','kumar@gmail.com'),(4,'Priya','Testing',55000,'Coimbatore','priya@gmail.com'),(5,'Ravi','Developer',48000,'Madurai','ravi@gmail.com'),(6,'Anitha','HR',65000,'Chennai','anitha@gmail.com'),(7,'Suresh','Manager',70000,'Salem','suresh@gmail.com'),(8,'Kaviya','Testing',42000,'Chennai','kaviya@gmail.com'),(9,'Karthik','Developer',52000,'Bangalore','karthik@gmail.com'),(10,'Divya','HR',58000,'Chennai','divya@gmail.com');


-- Task 5 - Update Records (DML)

-- Update one employee's salary
UPDATE Employees SET salary=75000 WHERE id=3;

-- Update an employee's department
UPDATE Employees SET department='Team Lead' WHERE id=2;

-- Update multiple columns in a single query
UPDATE Employees SET salary=65000,department='Senior Developer' WHERE id=5;


-- Task 6 - Delete Records (DML)

-- Delete an employee by ID
DELETE FROM Employees WHERE id=10;

-- Delete employees from a specific city
DELETE FROM Employees WHERE location='Salem';


-- Task 7 - Basic SELECT (DQL)

-- Display all employees
SELECT * FROM Employees;

-- Display only name and salary
SELECT name,salary FROM Employees;

-- Display distinct departments
SELECT DISTINCT department FROM Employees;

-- Display employees with salary greater than ₹40,000
SELECT * FROM Employees WHERE salary>40000;