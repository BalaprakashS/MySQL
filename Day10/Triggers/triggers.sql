-- Task 1
CREATE TABLE emp_insert_backup (emp_id INT, emp_name VARCHAR(100), department VARCHAR(100), salary DECIMAL(10,2), location VARCHAR(100), email VARCHAR(100), inserted_at DATETIME);

DELIMITER //

CREATE TRIGGER after_employee_insert
AFTER INSERT ON Employees
FOR EACH ROW
BEGIN
INSERT INTO emp_insert_backup VALUES (NEW.emp_id,NEW.emp_name,NEW.department,NEW.salary,NEW.location,NEW.email,NOW());
END //

DELIMITER ;

INSERT INTO Employees (emp_id,emp_name,department,salary,location,email) VALUES (11,'Arun','Developer',45000,'Chennai','arun@gmail.com');

SELECT * FROM emp_insert_backup;

-- Task 2
CREATE TABLE emp_update_backup (emp_id INT, emp_name VARCHAR(100), old_salary DECIMAL(10,2), new_salary DECIMAL(10,2), updated_at DATETIME);

DELIMITER //

CREATE TRIGGER after_employee_update
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
IF OLD.salary <> NEW.salary THEN
INSERT INTO emp_update_backup VALUES (OLD.emp_id,OLD.emp_name,OLD.salary,NEW.salary,NOW());
END IF;
END //

DELIMITER ;

UPDATE Employees SET salary=75000 WHERE emp_id=11;

SELECT * FROM emp_update_backup;





