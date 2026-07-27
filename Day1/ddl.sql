
-- ===========================
-- Task 1 - Create Database
-- ===========================

CREATE DATABASE CompanyDB;

SHOW DATABASES;

USE CompanyDB;


-- ===========================
-- Task 2 - Create Employees Table
-- ===========================

CREATE TABLE Employees(
    emp_id INT,
    emp_name VARCHAR(100),
    department VARCHAR(100),
    salary INT,
    city VARCHAR(100)
);

DESC Employees;


-- ===========================
-- Task 3 - Add New Columns
-- ===========================

ALTER TABLE Employees
ADD email VARCHAR(100);

ALTER TABLE Employees
ADD phone INT;

ALTER TABLE Employees
ADD experience INT;

DESC Employees;


-- ===========================
-- Task 4 - Modify Data Types
-- ===========================

ALTER TABLE Employees
MODIFY salary BIGINT;

ALTER TABLE Employees
MODIFY phone BIGINT;

DESC Employees;


-- ===========================
-- Task 5 - Rename Columns
-- ===========================

ALTER TABLE Employees
CHANGE emp_name employee_name VARCHAR(100);

ALTER TABLE Employees
CHANGE city location VARCHAR(100);

DESC Employees;


-- ===========================
-- Task 6 - Remove Columns
-- ===========================

ALTER TABLE Employees
DROP COLUMN experience;

ALTER TABLE Employees
DROP COLUMN email;

DESC Employees;


-- ===========================
-- Task 7 - Rename Table
-- ===========================

RENAME TABLE Employees TO EmployeeDetails;

SHOW TABLES;


-- ===========================
-- Task 8 - Create Students Table
-- ===========================

CREATE TABLE Students(
    student_id INT,
    student_name VARCHAR(100),
    course VARCHAR(100),
    age INT,
    city VARCHAR(100)
);

DESC Students;

ALTER TABLE Students
ADD mobile BIGINT;

DESC Students;


-- ===========================
-- Task 9 - Truncate Table
-- ===========================

TRUNCATE TABLE EmployeeDetails;

DESC EmployeeDetails;


-- ===========================
-- Task 10 - Delete Database
-- ===========================

DROP TABLE Students;

DROP TABLE EmployeeDetails;

DROP DATABASE CompanyDB;

SHOW DATABASES;



/*=====================================================
                BONUS CHALLENGE
=====================================================*/


CREATE DATABASE CollegeDB;

USE CollegeDB;


-- Create Students Table

CREATE TABLE Students(
    student_id INT,
    student_name VARCHAR(100),
    age INT,
    city VARCHAR(100)
);


-- Create Teachers Table

CREATE TABLE Teachers(
    teacher_id INT,
    teacher_name VARCHAR(100),
    subject VARCHAR(100),
    salary INT
);


-- Create Courses Table

CREATE TABLE Courses(
    course_id INT,
    course_name VARCHAR(100),
    duration INT,
    fees INT
);


-- ===========================
-- Add One Column
-- ===========================

ALTER TABLE Students
ADD mobile BIGINT;

ALTER TABLE Teachers
ADD email VARCHAR(100);

ALTER TABLE Courses
ADD trainer VARCHAR(100);


-- ===========================
-- Modify One Column
-- ===========================

ALTER TABLE Students
MODIFY age BIGINT;

ALTER TABLE Teachers
MODIFY salary BIGINT;

ALTER TABLE Courses
MODIFY fees BIGINT;


-- ===========================
-- Rename One Column
-- ===========================

ALTER TABLE Students
CHANGE city location VARCHAR(100);

ALTER TABLE Teachers
CHANGE subject specialization VARCHAR(100);

ALTER TABLE Courses
CHANGE duration course_duration INT;


-- ===========================
-- Delete One Column
-- ===========================

ALTER TABLE Students
DROP COLUMN mobile;

ALTER TABLE Teachers
DROP COLUMN email;

ALTER TABLE Courses
DROP COLUMN trainer;


-- ===========================
-- Rename One Table
-- ===========================

RENAME TABLE Courses TO CourseDetails;

SHOW TABLES;


-- ===========================
-- Drop Tables
-- ===========================

DROP TABLE Students;

DROP TABLE Teachers;

DROP TABLE CourseDetails;


-- ===========================
-- Drop Database
-- ===========================

DROP DATABASE CollegeDB;

SHOW DATABASES;

