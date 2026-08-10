USE employeedb;

SHOW TABLES;

TRUNCATE TABLE Employees;

INSERT INTO Employees (id, name, department, salary, city) VALUES
(1, 'Aakash', 'Developer', 60000, 'Chennai'),
(2, 'Priya', 'Developer', 65000, 'Chennai'),
(3, 'Rahul', 'Tester', 40000, 'Madurai'),
(4, 'Sneha', 'HR', 45000, 'Salem'),
(5, 'Karthik', 'Developer', 70000, 'Chennai'),
(6, 'Meena', 'Manager', 80000, 'Madurai'),
(7, 'Arun', 'Tester', 45000, 'Salem'),
(8, 'Divya', 'HR', 50000, 'Chennai'),
(9, 'Vijay', 'Manager', 85000, 'Coimbatore'),
(10, 'Anu', 'Developer', 55000, 'Coimbatore'),
(11, 'Ramesh', 'Developer', 62000, 'Trichy'),
(12, 'Kavya', 'Tester', 48000, 'Chennai'),
(13, 'Suresh', 'HR', 52000, 'Madurai'),
(14, 'Nisha', 'Manager', 90000, 'Salem'),
(15, 'Ajay', 'Developer', 75000, 'Coimbatore'),
(16, 'Keerthi', 'Tester', 43000, 'Trichy'),
(17, 'Hari', 'HR', 47000, 'Chennai'),
(18, 'Lavanya', 'Developer', 68000, 'Madurai'),
(19, 'Praveen', 'Manager', 95000, 'Trichy'),
(20, 'Swathi', 'Tester', 46000, 'Coimbatore');

SELECT * FROM Employees;

SELECT department, COUNT(*) AS employee_count FROM Employees GROUP BY department HAVING COUNT(*) > 3;


