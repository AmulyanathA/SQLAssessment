USE hcl_sql_assessment3;

-- Q18: INNER JOIN employee names with department names
SELECT e.Employee_ID, e.Employee_Name, d.Department_Name
FROM Employee e
INNER JOIN Department d ON e.Department_ID = d.Department_ID;

-- Q19: LEFT JOIN all employees including without a department
SELECT e.Employee_ID, e.Employee_Name, d.Department_Name
FROM Employee e
LEFT JOIN Department d ON e.Department_ID = d.Department_ID;

-- Q20: RIGHT JOIN all departments including without employees
SELECT e.Employee_ID, e.Employee_Name, d.Department_Name
FROM Employee e
RIGHT JOIN Department d ON e.Department_ID = d.Department_ID;

-- Q21: FULL OUTER JOIN equivalent using LEFT JOIN, RIGHT JOIN, and UNION
SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
LEFT JOIN Department d ON e.Department_ID = d.Department_ID
UNION
SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
RIGHT JOIN Department d ON e.Department_ID = d.Department_ID;

-- Q22: Employee count per department using GROUP BY
SELECT d.Department_ID, d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- Q23: Average salary per department
SELECT d.Department_ID, d.Department_Name, ROUND(AVG(e.Salary), 2) AS Average_Salary
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- Q24: Departments having more than one employee using HAVING
SELECT d.Department_ID, d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
INNER JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1;

-- Q25: Maximum and minimum salary
SELECT MAX(Salary) AS Max_Salary, MIN(Salary) AS Min_Salary
FROM Employee;

-- Q26: Total salary expenditure by department
SELECT d.Department_ID, d.Department_Name, COALESCE(SUM(e.Salary), 0) AS Total_Salary_Expenditure
FROM Department d
LEFT JOIN Employee e ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- Q27: Department names and count of employees earning > 50000
SELECT d.Department_Name, COUNT(e.Employee_ID) AS High_Earner_Count
FROM Department d
LEFT JOIN Employee e
    ON d.Department_ID = e.Department_ID AND e.Salary > 50000
GROUP BY d.Department_ID, d.Department_Name;