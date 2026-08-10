-- Task 1 
CREATE DATABASE DML_Practice;

USE DML_Practice;

CREATE TABLE Employees (id INT PRIMARY KEY, name VARCHAR(100), department VARCHAR(50), salary DECIMAL(10,2), city VARCHAR(50));

INSERT INTO Employees VALUES (1,'Bala','Developer',45000,'Chennai'),(2,'Arun','HR',50000,'Bangalore'),(3,'Kumar','Developer',60000,'Chennai'),(4,'Priya','Testing',55000,'Coimbatore'),(5,'Ravi','Developer',48000,'Madurai');

SELECT * FROM Employees;

-- Task 2

CREATE TABLE Students (student_id INT PRIMARY KEY, student_name VARCHAR(100), course VARCHAR(50), age INT, city VARCHAR(50));

INSERT INTO Students VALUES (1,'Bala','CSE',22,'Chennai'),(2,'Arun','ECE',21,'Bangalore'),(3,'Priya','CSE',19,'Chennai'),(4,'Kaviya','IT',20,'Madurai'),(5,'Ravi','CSE',23,'Coimbatore'),(6,'Suresh','MECH',18,'Chennai'),(7,'Anitha','IT',21,'Chennai'),(8,'Karthik','ECE',19,'Salem');

SELECT * FROM Students;

DELETE FROM Employees WHERE id=5;

SELECT * FROM Employees;
