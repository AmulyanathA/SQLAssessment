CREATE DATABASE IF NOT EXISTS hcl_sql_assessment3;
USE hcl_sql_assessment3;

DROP TABLE IF EXISTS Project;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10, 2) NOT NULL CHECK (Salary > 0),
    City VARCHAR(50) NOT NULL,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Project (
    Project_ID INT PRIMARY KEY,
    Project_Name VARCHAR(100) NOT NULL,
    Department_ID INT NULL,
    Budget DECIMAL(12, 2) NOT NULL CHECK (Budget > 0),
    CONSTRAINT fk_project_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);