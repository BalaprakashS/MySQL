USE employeedb ;

SHOW tables ;

SELECT * FROM Employees WHERE salary > (SELECT AVG(salary) FROM Employees);

SELECT * FROM Employees WHERE salary = (SELECT MAX(salary) FROM Employees);

SELECT * FROM Employees WHERE salary = (SELECT MIN(salary) FROM Employees);

SELECT * FROM Employees WHERE department = (SELECT department FROM Employees WHERE emp_name = 'Rahul');



