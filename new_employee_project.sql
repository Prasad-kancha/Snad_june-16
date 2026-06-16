select * from emp;

create table employee (
Empid int,
name varchar(50),
salary int
);

insert into employee values
(1,'prasa',40000); 

insert into employee values
(2,'ravi',50000),
(3,'raju',65000),
(4,'sai',75000),
(5,'anu',70000),
(6,'ranji',80000);

select * from empl;

create view name_salary as
select name,salary from employee;

create view salary as 
select Empid,salary from employee;

select * from name_salary;

select * from salary;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

drop table Employees;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    DeptID INT,
    Salary DECIMAL(10,2),
    ManagerID INT NULL,
    HireDate DATE,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100),
    Budget DECIMAL(12,2)
);

CREATE TABLE EmployeeProjects (
    EmpID INT,
    ProjectID INT,
    PRIMARY KEY(EmpID, ProjectID),
    FOREIGN KEY(EmpID) REFERENCES Employees(EmpID),
    FOREIGN KEY(ProjectID) REFERENCES Projects(ProjectID)
);

INSERT INTO Departments VALUES
(1,'HR'),
(2,'IT'),
(3,'Finance'),
(4,'Sales');

INSERT INTO Employees VALUES
(101,'John',2,70000,NULL,'2020-01-15'),
(102,'Sarah',2,85000,101,'2019-03-10'),
(103,'David',3,65000,NULL,'2021-05-12'),
(104,'Emma',1,55000,NULL,'2022-07-01'),
(105,'Mike',4,60000,NULL,'2021-02-11'),
(106,'Sophia',2,90000,101,'2018-11-20'),
(107,'James',3,NULL,103,'2023-01-01'),
(108,'Olivia',4,75000,105,'2020-06-18');

INSERT INTO Projects VALUES
(1,'ERP System',500000),
(2,'Payroll System',150000),
(3,'CRM Upgrade',250000);


INSERT INTO EmployeeProjects VALUES
(101,1),
(102,1),
(103,2),
(104,2),
(105,3),
(106,1),
(107,2),
(108,3);


SELECT *
FROM Employees
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
);

SELECT *
FROM Employees
WHERE DeptID IN
(
    SELECT DeptID
    FROM Employees
    WHERE Salary > 80000
);

SELECT *
FROM Employees
WHERE Salary > ANY
(
    SELECT Salary
    FROM Employees
    WHERE DeptID = 3
);


SELECT *
FROM Employees e
WHERE Salary =
(
    SELECT MAX(Salary)
    FROM Employees
    WHERE DeptID = e.DeptID
);

CREATE VIEW EmployeeSummary AS
SELECT
    e.EmpID,
    e.EmpName,
    d.DeptName,
    e.Salary
FROM Employees e
JOIN Departments d
ON e.DeptID = d.DeptID;


SELECT * FROM EmployeeSummary;


UPDATE EmployeeSummary
SET Salary = 95000
WHERE EmpID = 102;

SELECT * FROM Employees
WHERE EmpID = 102;

CREATE INDEX IX_Employee_Name
ON Employees(EmpName);

SELECT *
FROM Employees
WHERE EmpName='Sarah';

CREATE NONCLUSTERED INDEX IX_Salary
ON Employees(Salary);

SELECT
EmpID,
EmpName,
COALESCE(Salary,0) AS Salary
FROM Employees;

SELECT
EmpID,
EmpName,
ISNULL(Salary,0)
FROM Employees;


BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 5000
WHERE EmpID = 101;

COMMIT;

BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 10000
WHERE EmpID = 102;

ROLLBACK;

SELECT *
FROM Employees
WHERE EmpID = 102;

BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary - 5000
WHERE EmpID = 101;

UPDATE Employees
SET Salary = Salary + 5000
WHERE EmpID = 102;

COMMIT;



