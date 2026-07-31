/*1. Scenario - Employee Search Performance
The HR department frequently searches employees using their Email Address. As the Employee table has grown to over 10 lakh records, searching has become slow.
Create an appropriate Index to improve the search performance.
Task
• Create an index on the Email column.
• Verify that the index is created.
• Search for an employee using the Email column.*/

use employee_db;
-- CREATE INDEX
select * from employee7;
CREATE UNIQUE INDEX idx_email
ON Employee7 (Email);
-- SEARCH EMPLOYEE WITH INDEX
SELECT *
FROM Employee7
WHERE Email = 'rahul@gmail.com';
-- Verify Index
SHOW INDEX FROM Employee7;

/*2. Sceanrio - Product Search Optimization
An e-commerce company frequently searches products based on both Category and Price.
The Product table contains more than 5 million records, and the search queries are taking too much time.
Create a suitable index to improve the performance.
Task
• Create a Composite Index on Category and Price.
• Display all products in the Electronics category whose price is greater than 50000.
• Explain why a Composite Index is suitable for this query.*/	
-- CREATE COMPOSITE INDEX
CREATE INDEX idx_category_price
ON Product (Category, Price);
-- DISPLAY PRODUCTS GREATER THAN 50000
SELECT *
FROM Product
WHERE Category = 'Laptop'
AND Price > 50000;

SHOW INDEX FROM Product;

/*3. Scenario - Employee Audit Log
Whenever a new employee joins the company, the HR team wants to automatically maintain an Employee Audit Log.
Every new employee inserted into the Employee table should automatically create a record in the Employee_Log table.
Task
• Create an AFTER INSERT Trigger.
• Whenever a new employee is inserted, automatically insert:
o Employee_ID
o Action = 'Inserted'
o Current Date & Time into Employee_Log.
• Insert one employee and display both tables.*/
-- CREATE AFTER INSERT TRIGGER
DELIMITER //

CREATE TRIGGER trg_employee_insert
AFTER INSERT
ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Log
    (Emp_ID, Action_Performed, Action_Time)
    VALUES
    (NEW.Emp_ID, 'Inserted', NOW());
END //

DELIMITER ;

INSERT INTO Employees VALUES
(108,'Jeyapriya','IT',60000);

select * from employee_log;

/*4. Scenario - Salary Validation
The Finance department has introduced a new rule.
An employee's salary should never become negative.
If any user tries to update a salary with a negative value, the database should reject the update and display an error message.
Task
• Create a BEFORE UPDATE Trigger.
• Prevent updating a salary if it is less than 0.
• Display the message:*/
-- CREATE BEFORE UPDATE TRIGGER
DELIMITER //

CREATE TRIGGER trg_salary_validation
BEFORE UPDATE
ON Employees
FOR EACH ROW
BEGIN
    IF NEW.Salary < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be negative';
    END IF;
END //

DELIMITER ;
set SQL_SAFE_UPDATES=0;
-- VALID UPDATE
UPDATE Employees
SET Salary = 65000
WHERE Emp_ID = 102;
-- INVALID UPDATE
UPDATE Employees
SET Salary = -10000
WHERE Emp_ID = 103;

select * from employees;

/*5. Scenario - Customer Email Validation
A banking application stores customer details.
Business requirements:
1. No two customers should have the same Email Address.
2. The customer's Age must be at least 18 years before registration.
Implement the required database objects.*/

DELIMITER //

CREATE TRIGGER trg_age_validation
BEFORE INSERT
ON Customer2
FOR EACH ROW
BEGIN
    IF NEW.Age < 18 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer age must be at least 18 years';
    END IF;
END //

DELIMITER ;
-- INSERT VALID RECORDS
INSERT INTO Customer2
VALUES
(101, 'Rahul', 'rahul@gmail.com', 25, 'Chennai'),
(102, 'Priya', 'priya@gmail.com', 30, 'Bangalore'),
(103, 'Arun', 'arun@gmail.com', 22, 'Hyderabad');
-- TESTING DUPLICATE EMAIL
INSERT INTO Customer2
VALUES
(104, 'Meena', 'rahul@gmail.com', 28, 'Mumbai');
-- TEST AGE VALIDATION
INSERT INTO Customer2
VALUES
(105, 'Anitha', 'anitha@gmail.com', 16, 'Delhi');
