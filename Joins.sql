CREATE DATABASE JoinDB;
USE JoinDB;

-- Create Departments table
CREATE TABLE Departments (
  DeptID INT PRIMARY KEY,
  DeptName VARCHAR(50)
);

-- Create Employees table
CREATE TABLE Employees (
  EmpID INT PRIMARY KEY,
  Name VARCHAR(50),
  DeptID INT,
  Salary INT
);

-- Insert data into Departments
INSERT INTO Departments VALUES (1, 'IT'), (2, 'HR');

-- Insert data into Employees
INSERT INTO Employees VALUES (101, 'Priya', 1, 50000),
                             (102, 'Rahul', 2, 45000);

-- INNER JOIN: fetch employee with their department name
SELECT Name, DeptName 
FROM Employees
INNER JOIN Departments 
ON Employees.DeptID = Departments.DeptID;

-- Aggregation: Find average salary per department
SELECT DeptID, AVG(Salary) AS AvgSalary 
FROM Employees 
GROUP BY DeptID;
