
CREATE DATABASE IF NOT EXISTS sqll;
USE sqll;

-- =====================================
-- 1. CREATE DEPARTMENT TABLE
-- =====================================

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50),
    Location VARCHAR(50)
);

-- =====================================
-- 2. CREATE EMPLOYEE TABLE
-- =====================================

CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Salary INT,
    City VARCHAR(50),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- =====================================
-- 3. INSERT DEPARTMENT DATA
-- =====================================

INSERT INTO Department VALUES
(101, 'IT', 'Pune'),
(102, 'HR', 'Mumbai'),
(103, 'Finance', 'Delhi'),
(104, 'Marketing', 'Nashik'),
(105, 'Sales', 'Bangalore');

-- =====================================
-- 4. INSERT EMPLOYEE DATA
-- =====================================

INSERT INTO Employee VALUES
(1, 'Rahul', 45000, 'Pune', 101),
(2, 'Amit', 35000, 'Mumbai', 102),
(3, 'Priya', 55000, 'Pune', 101),
(4, 'Sneha', 40000, 'Delhi', 103),
(5, 'Vikas', 30000, 'Nashik', 104),
(6, 'Neha', 60000, 'Bangalore', 101),
(7, 'Karan', 25000, 'Mumbai', NULL);

-- =====================================
-- 5. INNER JOIN QUERIES
-- =====================================

-- 1. Employee names and department names

SELECT e.Emp_Name, d.Dept_Name
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID;


-- 2. Employee name, salary and department location

SELECT e.Emp_Name, e.Salary, d.Location
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID;


-- 3. Employees belonging to IT department

SELECT *
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
WHERE d.Dept_Name = 'IT';


-- 4. Employees working in departments located in Mumbai

SELECT *
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
WHERE d.Location = 'Mumbai';


-- 5. Employees whose salary is greater than 40000

SELECT e.Emp_Name, d.Dept_Name, e.Salary
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
WHERE e.Salary > 40000;


-- 6. Employees belonging to IT and HR departments

SELECT *
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
WHERE d.Dept_Name IN ('IT', 'HR');


-- 7. Employees whose department location is not Pune

SELECT *
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
WHERE d.Location != 'Pune';


-- 8. Employee names and department names in ascending order

SELECT e.Emp_Name, d.Dept_Name
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
ORDER BY d.Dept_Name ASC;


-- 9. All matching employee and department records

SELECT *
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID;


-- 10. Top 3 highest-paid employees with department names

SELECT e.*, d.Dept_Name
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
ORDER BY e.Salary DESC
LIMIT 3;


-- 11. Maximum salary in each department

SELECT d.Dept_Name, MAX(e.Salary) AS Sal
FROM Employee e
INNER JOIN Department d
ON d.Dept_ID = e.Dept_ID
GROUP BY d.Dept_Name;


-- 12. Average salary in each department

SELECT d.Dept_Name, AVG(e.Salary) AS Avg
FROM Employee e
INNER JOIN Department d
ON e.Dept_ID = d.Dept_ID
GROUP BY d.Dept_Name;


-- =====================================
-- 6. LEFT JOIN QUERIES
-- =====================================

-- 13. All employees and their department details

SELECT *
FROM Employee e
LEFT JOIN Department d
ON e.Dept_ID = d.Dept_ID;


-- 14. All employees with their department names

SELECT e.*, d.Dept_Name
FROM Employee e
LEFT JOIN Department d
ON e.Dept_ID = d.Dept_ID;


-- 15. Employees who do not belong to any department

SELECT e.*, d.Dept_Name
FROM Employee e
LEFT JOIN Department d
ON e.Dept_ID = d.Dept_ID
WHERE d.Dept_Name IS NULL;


-- 16. Employee names and department locations for employees
-- without a matching department

SELECT e.Emp_Name, d.Location
FROM Employee e
LEFT JOIN Department d
ON e.Dept_ID = d.Dept_ID
WHERE d.Dept_Name IS NULL;


-- 17. All employees with department names sorted by salary

SELECT e.*, d.Dept_Name
FROM Employee e
LEFT JOIN Department d
ON e.Dept_ID = d.Dept_ID
ORDER BY e.Salary DESC;


-- 18. Departments that do not have any employees

SELECT d.Dept_Name
FROM Department d
LEFT JOIN Employee e
ON e.Dept_ID = d.Dept_ID
WHERE e.Emp_ID IS NULL;


-- 19. Count employees in each department,
-- including departments with zero employees,
-- having fewer than 5 employees

SELECT d.Dept_Name, COUNT(e.Emp_ID) AS Total_Employees
FROM Department d
LEFT JOIN Employee e
ON d.Dept_ID = e.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name
HAVING COUNT(e.Emp_ID) < 5;


-- 20. Maximum salary in each department,
-- including departments without employees

SELECT d.Dept_Name, MAX(e.Salary)
FROM Department d
LEFT JOIN Employee e
ON d.Dept_ID = e.Dept_ID
GROUP BY d.Dept_Name;



CREATE TABLE Salary_History (
    Emp_ID INT,
    Emp_Name VARCHAR(50),
    Old_Salary INT,
    New_Salary INT
);


DELIMITER $$

CREATE TRIGGER salary_update
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN
    INSERT INTO Salary_History
    VALUES (
        OLD.Emp_ID,
        OLD.Emp_Name,
        OLD.Salary,
        NEW.Salary
    );
END $$

DELIMITER ;


UPDATE Employee
SET Salary = 50000
WHERE Emp_ID = 1;

SELECT * FROM Salary_History;