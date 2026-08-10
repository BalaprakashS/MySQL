-- =====================================================
-- TASK 1 - CREATE DATABASE AND EMPLOYEES TABLE
-- =====================================================

CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Employees (id INT PRIMARY KEY, name VARCHAR(100), department VARCHAR(50), salary DECIMAL(10,2), city VARCHAR(50));


-- =====================================================
-- TASK 2 - DEPARTMENT, EMPLOYEE AND CITY TABLES
-- =====================================================

CREATE TABLE Department (department_id INT PRIMARY KEY AUTO_INCREMENT, department_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE City (city_id INT PRIMARY KEY AUTO_INCREMENT, city_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE Employee (employee_id INT PRIMARY KEY, employee_name VARCHAR(100) NOT NULL, department_id INT, city_id INT, salary DECIMAL(10,2), FOREIGN KEY (department_id) REFERENCES Department(department_id), FOREIGN KEY (city_id) REFERENCES City(city_id));


-- =====================================================
-- TASK 3 - ALTER EMPLOYEES TABLE
-- =====================================================

ALTER TABLE Employees ADD email VARCHAR(100);

ALTER TABLE Employees MODIFY salary DECIMAL(12,2);

ALTER TABLE Employees RENAME COLUMN city TO location;

ALTER TABLE Employees DROP COLUMN email;


-- =====================================================
-- TASK 4 - RENAME, TRUNCATE AND DROP
-- =====================================================

RENAME TABLE Employees TO EmployeeDetails;

TRUNCATE TABLE EmployeeDetails;

DROP TABLE EmployeeDetails;


-- =====================================================
-- TASK 5 - INSERT 15 EMPLOYEES
-- =====================================================

INSERT INTO Employee VALUES (1,'Rahul',1,1,55000),(2,'Arun',1,2,48000),(3,'Kiran',2,1,42000),(4,'Varun',2,3,38000),(5,'Anand',1,1,62000),(6,'Priya',3,4,58000),(7,'Rohan',1,5,45000),(8,'Karthik',4,1,51000),(9,'Aravind',2,1,35000),(10,'Mohan',5,2,47000),(11,'Sanjay',3,3,65000),(12,'Harish',1,1,59000),(13,'Divya',4,4,44000),(14,'Naveen',5,3,18000),(15,'Varsha',2,1,20000);


-- =====================================================
-- TASK 6 - INCREASE IT SALARY BY 5000
-- =====================================================

UPDATE Employee e JOIN Department d ON e.department_id=d.department_id SET e.salary=e.salary+5000 WHERE d.department_name='IT';


-- =====================================================
-- TASK 7 - HR EMPLOYEES CITY TO CHENNAI
-- =====================================================

UPDATE Employee e JOIN Department d ON e.department_id=d.department_id JOIN City c ON c.city_name='Chennai' SET e.city_id=c.city_id WHERE d.department_name='HR';


-- =====================================================
-- TASK 8 - DELETE SALARY LESS THAN 20000
-- =====================================================

DELETE FROM Employee WHERE salary<20000;


-- =====================================================
-- TASK 9 - SALARY CONDITIONS
-- =====================================================

SELECT * FROM Employee WHERE salary>40000;

SELECT * FROM Employee WHERE salary<60000;

SELECT e.* FROM Employee e JOIN City c ON e.city_id=c.city_id WHERE c.city_name='Chennai';


-- =====================================================
-- TASK 10 - TOP 5 HIGHEST AND TOP 3 LOWEST
-- =====================================================

SELECT * FROM Employee ORDER BY salary DESC LIMIT 5;

SELECT * FROM Employee ORDER BY salary ASC LIMIT 3;


-- =====================================================
-- TASK 11 - LIKE
-- =====================================================

SELECT * FROM Employee WHERE employee_name LIKE 'A%';

SELECT * FROM Employee WHERE employee_name LIKE '%n';

SELECT * FROM Employee WHERE employee_name LIKE '%ar%';


-- =====================================================
-- TASK 12 - IN OPERATOR
-- =====================================================

SELECT e.* FROM Employee e JOIN City c ON e.city_id=c.city_id WHERE c.city_name IN ('Chennai','Salem','Madurai');


-- =====================================================
-- TASK 13 - AGGREGATE FUNCTIONS
-- =====================================================

SELECT COUNT(*) AS Total_Employees,SUM(salary) AS Total_Salary,AVG(salary) AS Average_Salary,MAX(salary) AS Highest_Salary,MIN(salary) AS Lowest_Salary FROM Employee;


-- =====================================================
-- TASK 14 - DEPARTMENT-WISE EMPLOYEE COUNT
-- =====================================================

SELECT d.department_name,COUNT(e.employee_id) AS Employee_Count FROM Department d JOIN Employee e ON d.department_id=e.department_id GROUP BY d.department_id,d.department_name;


-- =====================================================
-- TASK 15 - CITY-WISE AVERAGE SALARY
-- =====================================================

SELECT c.city_name,AVG(e.salary) AS Average_Salary FROM City c JOIN Employee e ON c.city_id=e.city_id GROUP BY c.city_id,c.city_name;


-- =====================================================
-- TASK 16 - DEPARTMENTS HAVING MORE THAN 3 EMPLOYEES
-- =====================================================

SELECT d.department_name,COUNT(e.employee_id) AS Employee_Count FROM Department d JOIN Employee e ON d.department_id=e.department_id GROUP BY d.department_id,d.department_name HAVING COUNT(e.employee_id)>3;


-- =====================================================
-- TASK 17 - CITIES WITH AVERAGE SALARY > 45000
-- =====================================================

SELECT c.city_name,AVG(e.salary) AS Average_Salary FROM City c JOIN Employee e ON c.city_id=e.city_id GROUP BY c.city_id,c.city_name HAVING AVG(e.salary)>45000;


-- =====================================================
-- TASK 18 - SALARY GREATER THAN AVERAGE
-- =====================================================

SELECT * FROM Employee WHERE salary>(SELECT AVG(salary) FROM Employee);


-- =====================================================
-- TASK 19 - SAME DEPARTMENT AS RAHUL
-- =====================================================

SELECT * FROM Employee WHERE department_id=(SELECT department_id FROM Employee WHERE employee_name='Rahul');


-- =====================================================
-- TASK 20 - INNER JOIN EMPLOYEE REPORT
-- =====================================================

SELECT e.employee_name,d.department_name,c.city_name FROM Employee e INNER JOIN Department d ON e.department_id=d.department_id INNER JOIN City c ON e.city_id=c.city_id;


-- =====================================================
-- TASK 21 - HOSPITAL DATABASE
-- =====================================================

CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Department (department_id INT PRIMARY KEY AUTO_INCREMENT, department_name VARCHAR(100) NOT NULL);

CREATE TABLE Doctor (doctor_id INT PRIMARY KEY AUTO_INCREMENT, doctor_name VARCHAR(100) NOT NULL, specialization VARCHAR(100), department_id INT, FOREIGN KEY (department_id) REFERENCES Department(department_id));

CREATE TABLE Patient (patient_id INT PRIMARY KEY AUTO_INCREMENT, patient_name VARCHAR(100) NOT NULL, age INT, gender VARCHAR(20), phone VARCHAR(15));

CREATE TABLE Appointment (appointment_id INT PRIMARY KEY AUTO_INCREMENT, patient_id INT, doctor_id INT, appointment_date DATE, status VARCHAR(30), FOREIGN KEY (patient_id) REFERENCES Patient(patient_id), FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id));

CREATE TABLE Treatment (treatment_id INT PRIMARY KEY AUTO_INCREMENT, patient_id INT, doctor_id INT, treatment_name VARCHAR(150), treatment_date DATE, cost DECIMAL(10,2), FOREIGN KEY (patient_id) REFERENCES Patient(patient_id), FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id));

CREATE TABLE Billing (bill_id INT PRIMARY KEY AUTO_INCREMENT, patient_id INT, amount DECIMAL(10,2), bill_date DATE, payment_status VARCHAR(30), FOREIGN KEY (patient_id) REFERENCES Patient(patient_id));


-- =====================================================
-- TASK 22 - TEA SHOP DATABASE - 3NF
-- =====================================================

CREATE DATABASE TeaShopDB;
USE TeaShopDB;

CREATE TABLE TeaCategory (category_id INT PRIMARY KEY AUTO_INCREMENT, category_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE TeaProduct (product_id INT PRIMARY KEY AUTO_INCREMENT, product_name VARCHAR(100) NOT NULL, category_id INT, price DECIMAL(10,2), FOREIGN KEY (category_id) REFERENCES TeaCategory(category_id));

CREATE TABLE Customer (customer_id INT PRIMARY KEY AUTO_INCREMENT, customer_name VARCHAR(100) NOT NULL, phone VARCHAR(15));

CREATE TABLE Employee_TeaShop (employee_id INT PRIMARY KEY AUTO_INCREMENT, employee_name VARCHAR(100) NOT NULL, role VARCHAR(50));

CREATE TABLE TeaOrder (order_id INT PRIMARY KEY AUTO_INCREMENT, customer_id INT, employee_id INT, order_date DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY (customer_id) REFERENCES Customer(customer_id), FOREIGN KEY (employee_id) REFERENCES Employee_TeaShop(employee_id));

CREATE TABLE TeaOrderItem (order_item_id INT PRIMARY KEY AUTO_INCREMENT, order_id INT, product_id INT, quantity INT NOT NULL, price DECIMAL(10,2) NOT NULL, FOREIGN KEY (order_id) REFERENCES TeaOrder(order_id), FOREIGN KEY (product_id) REFERENCES TeaProduct(product_id));


-- =====================================================
-- TASK 23 - AFTER INSERT TRIGGER
-- =====================================================

CREATE TABLE employee_insert_backup (backup_id INT PRIMARY KEY AUTO_INCREMENT, employee_id INT, employee_name VARCHAR(100), department_id INT, city_id INT, salary DECIMAL(10,2), backup_time DATETIME);

DELIMITER //

CREATE TRIGGER after_employee_insert_backup AFTER INSERT ON Employee FOR EACH ROW
BEGIN
INSERT INTO employee_insert_backup (employee_id,employee_name,department_id,city_id,salary,backup_time) VALUES (NEW.employee_id,NEW.employee_name,NEW.department_id,NEW.city_id,NEW.salary,NOW());
END //

DELIMITER ;


-- =====================================================
-- TASK 24 - TRANSACTION
-- =====================================================

START TRANSACTION;

UPDATE Employee SET salary=salary+1000 WHERE employee_id=1;

SAVEPOINT salary_update;

UPDATE Employee SET salary=salary+2000 WHERE employee_id=2;

ROLLBACK TO SAVEPOINT salary_update;

COMMIT;


-- =====================================================
-- TASK 25 - GRANT AND REVOKE
-- =====================================================

CREATE USER 'company_user'@'localhost' IDENTIFIED BY 'Company@123';

GRANT SELECT,INSERT ON CompanyDB.* TO 'company_user'@'localhost';

REVOKE INSERT ON CompanyDB.* FROM 'company_user'@'localhost';

FLUSH PRIVILEGES;