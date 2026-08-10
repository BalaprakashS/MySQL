SELECT * FROM Employees WHERE salary > (SELECT AVG(salary) FROM Employees);

SELECT * FROM Employees WHERE salary = (SELECT MAX(salary) FROM Employees);

SELECT * FROM Employees WHERE salary = (SELECT MIN(salary) FROM Employees);

SELECT * FROM Employees WHERE department = (SELECT department FROM Employees WHERE emp_name='Bala');

SELECT * FROM Employees WHERE department IN (SELECT department FROM Employees WHERE salary > 40000);