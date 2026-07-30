-- 1. Index on Employee Name
-- Create INDEX
Use employee_DB;
CREATE INDEX idx_emp_name
ON Employee(Employee_Name); 

-- Query
SELECT *
FROM Employee
WHERE Employee_Name='Sara';

-- 2. Index on Department
-- CREATE INDEX
CREATE INDEX idx_department
ON Employee(Department);

-- Query
SELECT *
FROM Employee
WHERE Department='IT';

-- 3. Composite Index
-- CREATE INDEX
CREATE INDEX idx_dept_salary
ON Employee(Department,Salary);

-- Query
SELECT *
FROM Employee
WHERE Department='IT'
AND Salary>55000;

-- 4. Unique Index
CREATE TABLE Customer
(
Customer_ID INT,
Customer_Name VARCHAR(50),
Email VARCHAR(100)
);
-- Create Unique Index
CREATE UNIQUE INDEX idx_email
ON Customer(Email);
-- Insert
INSERT INTO Customer
VALUES
(1,'John','john@gmail.com');

-- 5. Index for ORDER BY
-- Create Index
CREATE INDEX idx_salary
ON Employee(Salary);
-- Query
SELECT *
FROM Employee
ORDER BY Salary DESC;