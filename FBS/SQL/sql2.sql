CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50),
    Location VARCHAR(50)
);
INSERT INTO Department VALUES
(101, 'IT', 'Pune'),
(102, 'HR', 'Mumbai'),
(103, 'Finance', 'Delhi'),
(104, 'Marketing', 'Nashik'),
(105, 'Sales', 'Bangalore');

CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Salary INT,
    City VARCHAR(50),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

INSERT INTO Employee VALUES
(1, 'Rahul', 45000, 'Pune', 101),
(2, 'Amit', 35000, 'Mumbai', 102),
(3, 'Priya', 55000, 'Pune', 101),
(4, 'Sneha', 40000, 'Delhi', 103),
(5, 'Vikas', 30000, 'Nashik', 104),
(6, 'Neha', 60000, 'Bangalore', 101),
(7, 'Karan', 25000, 'Mumbai', NULL),
(8, 'Rohit', 50000, 'Mumbai', 102),
(9, 'Pooja', 65000, 'Delhi', 103),
(10, 'Aakash', 55000, 'Pune', 104); 

--  Find employees whose salary is greater than the average salary of all employees. by subqery
SELECT * FROM Employee 
WHERE Salary > (SELECT AVG(Salary) FROM Employee)

-- Find employees whose salary is less than the average salary of all employees.
SELECT * FROM Employee
WHERE Salary < ( SELECT AVG(Salary) FROM Employee);

-- Find employees who earn the highest salary.

SELECT Emp_Name, Salary
FROM Employee
WHERE Salary = (
    SELECT DISTINCT Salary
    FROM Employee
    ORDER BY Salary DESC
    LIMIT 1 OFFSET 1
);

-- Find employees whose salary is greater than Rahul's salary.

SELECT * FROM Employee
WHERE Salary > (
    SELECT Salary
    FROM Employee
    WHERE Emp_Name = 'Rahul'
);

-- 6. Find employees who work in the IT department.
SELECT *
FROM Employee
WHERE Dept_ID = (
    SELECT Dept_ID
    FROM Department
    WHERE Dept_Name = 'IT'
);

-- 6. Find employees who work in the IT or HR department.

SELECT * FROM Employee
WHERE Dept_ID IN (
    SELECT Dept_ID
    FROM Department
    WHERE Dept_Name = 'IT' OR Dept_Name = 'HR'
);

-- Find Department Where There Is Zero Employee.

SELECT * FROM Department
WHERE Dept_ID NOT IN (
    SELECT Dept_ID
    FROM Employee
    WHERE Dept_ID IS NOT NULL
);

-- Finding departments with at least one employee.

SELECT * FROM Department
WHERE Dept_ID IN (
    SELECT Dept_ID
    FROM Employee
);

-- SELECT Employees Whose Salary is greater than avg salary from finance depratment.

SELECT * FROM Employee
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employee
    WHERE Dept_ID = (
        SELECT Dept_ID
        FROM Department
        WHERE Dept_Name = 'Finance'
    )
);

-- SELECT Employees With Max Salary With repspect to depratment.


SELECT * FROM Employee AS e
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employee
    WHERE e.Dept_ID = Dept_ID
);