/* 1.Scenario
The HR department wants to identify employees who are earning more than the average salary of their respective department.
Additionally, management wants to include only those departments where the department's average salary is greater than the overall company average salary.
Display the following details:
• Employee ID
• Employee Name
• Department
• Employee Salary
• Department Average Salary
• Company Average Salary
Sort the result by:
1. Department (Ascending)
2. Employee Salary (Descending)*/

WITH DEPT_AVG as 
(
   select DEPARTMENT, AVG(SALARY) as DEPT_AVERAGE_SALARY
   from employees group by DEPARTMENT
),
COMPANY_AVG AS
(
   select AVG(SALARY) AS COMPANY_AVERAGE_SALARY from Employees
)
select e. EMP_ID, e.EMP_NAME, e.Salary As employee_salary, d. DEPT_AVERAGE_SALARY, c. COMPANY_AVERAGE_SALARY 
from Employees e 
JOIN DEPT_AVG d 
ON e.DEPARTMENT = d.DEPARTMENT
CROSS JOIN COMPANY_AVG c
where e. Salary > d.DEPT_AVERAGE_SALARY and d.DEPT_AVERAGE_SALARY > c.COMPANY_AVERAGE_SALARY
Order by e.department ASC , e.salary DESC;

/*2. Sceanrio Top Performing Customers Analysis (Advanced)
The Sales team wants to identify high-value customers based on their total purchase amount.
Generate a report that displays only customers who satisfy all of the following conditions:
• Their total purchase amount is greater than the average total purchase amount of all customers.
• They have placed more than 3 orders.
• Their latest order was placed in the current year.
Display:
• Customer ID
• Customer Name
• Total Orders
• Total Purchase Amount
• Latest Order Date
Sort the report by:
1. Total Purchase Amount (Descending)
2. Total Orders (Descending)*/

WITH Customer_Summary AS
(SELECT c.Cust_ID, c.Cust_Name,COUNT(o.Order_ID) AS Total_Orders,SUM(o.Order_Amount) AS Total_Purchase_Amount,MAX(o.Order_Date) AS Latest_Order_Date
FROM Customer_table c
INNER JOIN Orders_table o
ON c.Cust_ID = o.Cust_ID
GROUP BY c.Cust_ID, c.Cust_Name
)
SELECT Cust_ID, Cust_Name, Total_Orders, Total_Purchase_Amount, Latest_Order_Date
FROM Customer_Summary
WHERE Total_Purchase_Amount >
(SELECT AVG(Total_Purchase_Amount) FROM Customer_Summary)
AND Total_Orders > 3
AND YEAR(Latest_Order_Date) = YEAR(CURDATE())
ORDER BY Total_Purchase_Amount DESC,
Total_Orders DESC;
use employee_db;
select * from customer_table;
select * from orders_table;