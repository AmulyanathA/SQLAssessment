USE hcl_sql_assessment3;

-- Q28: Create HighSalaryEmployees view (> 50000)
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > 50000;

-- Q29: Query HighSalaryEmployees view
SELECT * FROM HighSalaryEmployees;

-- Q30: Create index on City
CREATE INDEX idx_employee_city ON Employee(City);

-- Q32: Table with PRIMARY KEY, NOT NULL, UNIQUE, CHECK, and FOREIGN KEY
DROP TABLE IF EXISTS Employee_Audit_Profile;
CREATE TABLE Employee_Audit_Profile (
    Profile_ID INT PRIMARY KEY,
    Employee_ID INT NOT NULL UNIQUE,
    Work_Email VARCHAR(100) NOT NULL UNIQUE,
    Experience_Years INT NOT NULL CHECK (Experience_Years >= 0),
    CONSTRAINT fk_profile_emp
        FOREIGN KEY (Employee_ID)
        REFERENCES Employee(Employee_ID)
        ON DELETE CASCADE
);

-- Q33: ON DELETE CASCADE vs ON DELETE SET NULL demo
DROP TABLE IF EXISTS Demo_Child_Cascade;
DROP TABLE IF EXISTS Demo_Child_SetNull;
DROP TABLE IF EXISTS Demo_Parent;

CREATE TABLE Demo_Parent (
    Parent_ID INT PRIMARY KEY,
    Parent_Name VARCHAR(50) NOT NULL
);

CREATE TABLE Demo_Child_Cascade (
    Child_ID INT PRIMARY KEY,
    Parent_ID INT,
    FOREIGN KEY (Parent_ID) REFERENCES Demo_Parent(Parent_ID) ON DELETE CASCADE
);

CREATE TABLE Demo_Child_SetNull (
    Child_ID INT PRIMARY KEY,
    Parent_ID INT,
    FOREIGN KEY (Parent_ID) REFERENCES Demo_Parent(Parent_ID) ON DELETE SET NULL
);

INSERT INTO Demo_Parent VALUES (1, 'Dept_A'), (2, 'Dept_B');
INSERT INTO Demo_Child_Cascade VALUES (10, 1);
INSERT INTO Demo_Child_SetNull VALUES (20, 2);

DELETE FROM Demo_Parent WHERE Parent_ID = 1;
DELETE FROM Demo_Parent WHERE Parent_ID = 2;

SELECT * FROM Demo_Child_Cascade;
SELECT * FROM Demo_Child_SetNull;

-- Q34: Invalid Department_ID test (fails FK constraint)
-- INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City)
-- VALUES (99, 'InvalidDeptUser', 999, 45000, 'Hyderabad');