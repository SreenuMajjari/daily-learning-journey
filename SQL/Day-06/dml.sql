-- DML is used to manipulate the data stored inside tables.
-- INSERT UPDATE DELETE

CREATE TABLE Employee (
    Emp_Id INT PRIMARY KEY,
    Emp_Name VARCHAR(50) NOT NULL,
    Age INT,
    City VARCHAR(50),
    Salary DECIMAL(10,2),
    Department VARCHAR(50)
);

INSERT INTO Employee
VALUES
(1, 'Ravi', 22, 'Hyderabad', 25000, 'IT'),
(2, 'Kumar', 24, 'Chennai', 30000, 'HR'),
(3, 'Priya', 21, 'Bangalore', 28000, 'IT'),
(4, 'Sita', 23, 'Mumbai', 35000, 'Finance'),
(5, 'Arjun', 25, 'Delhi', 40000, 'Sales'),
(6, 'Anil', 27, 'Hyderabad', 45000, 'IT'),
(7, 'Divya', 26, 'Pune', 38000, 'HR'),
(8, 'Rahul', 28, 'Chennai', 50000, 'Finance');
INSERT INTO Employee VALUES(9,'Manoj',29,'Hyderabad',55000,'IT');
INSERT INTO Employee(Emp_Id,Emp_Name,Age,City) VALUES(10,'Sneha',25,'Pune');

UPDATE Employee
SET Salary=32000
WHERE Emp_Id=10;

UPDATE Employee
SET City='Bangalore'
WHERE Emp_Name='Ravi';

UPDATE Employee
SET Age=26, Salary=35000 ,Department='IT'
WHERE Emp_Name='Kumar';

DELETE FROM Employee
WHERE Emp_Id=8;

DELETE FROM Employee
WHERE City='Chennai';

DELETE FROM Employee
WHERE Age>25 AND Salary < 40000;

DELETE FROM Employee
WHERE Department IN ('HR','Finance') OR Age < 25;

SELECT * FROM Employee;
