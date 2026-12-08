-- Day-2 Set-2
CREATE TABLE employees (
  emp_id INT PRIMARY KEY, emp_name VARCHAR(20), department VARCHAR(15),
  job_role VARCHAR(15), salary INT, city VARCHAR(15), join_year INT
);

INSERT INTO employees VALUES
(1,'Ravi','IT','Developer',65000,'Bengaluru',2019),
(2,'Sana','IT','Developer',72000,'Hyderabad',2018),
(3,'Karthik','IT','Tester',48000,'Bengaluru',2021),
(4,'Meena','IT','Analyst',55000,'Chennai',2020),
(5,'Joseph','IT','Developer',80000,'Bengaluru',2016),
(6,'Lakshmi','HR','Recruiter',42000,'Chennai',2020),
(7,'Arvind','HR','Manager',78000,'Hyderabad',2015),
(8,'Nisha','HR','Recruiter',40000,'Bengaluru',2022),
(9,'Rohit','HR','Executive',36000,'Chennai',2023),
(10,'Priya','Finance','Accountant',52000,'Bengaluru',2019),
(11,'Suresh','Finance','Auditor',61000,'Hyderabad',2017),
(12,'Anjali','Finance','Accountant',50000,'Chennai',2021),
(13,'Vikas','Finance','Manager',90000,'Bengaluru',2014),
(14,'Deepak','Finance','Analyst',58000,'Hyderabad',2020),
(15,'Tara','Sales','Executive',38000,'Chennai',2022),
(16,'Imran','Sales','Executive',41000,'Bengaluru',2021),
(17,'Pallavi','Sales','Manager',85000,'Hyderabad',2016),
(18,'Gautham','Sales','Executive',39000,'Hyderabad',2023),
(19,'Sneha','Sales','Associate',33000,'Chennai',2024),
(20,'Naveen','Operations','Supervisor',46000,'Bengaluru',2018),
(21,'Harsha','Operations','Coordinator',37000,'Chennai',2022),
(22,'Bharat','Operations','Supervisor',47000,'Hyderabad',2019),
(23,'Kavya','Operations','Manager',82000,'Bengaluru',2015),
(24,'Zoya','IT','Tester',46000,'Hyderabad',2022),
(25,'Omkar','IT','Analyst',59000,'Bengaluru',2019),
(26,'Yash','Operations','Coordinator',35000,'Bengaluru',2023);

-- SELECT * FROM employees;

-- How many employees work in each city?
SELECT city,COUNT(*) AS Total
FROM employees
GROUP BY city;

-- For each department, find the average salary rounded to 2 decimals, counting only employees who joined in 2019 or later. Show the highest average first.
SELECT department,ROUND(AVG(salary),2) as Avg
FROM employees
WHERE join_year>=2019
GROUP BY department
ORDER BY ROUND(AVG(salary),2) DESC;


-- Which departments have at least 5 employees? Show the department and its headcount.
SELECT department,COUNT(*) as Head_Count
FROM employees
GROUP BY department
HAVING COUNT(*) >=5;

-- For each department, how many different job roles exist?
SELECT department,COUNT(DISTINCT(job_role)) AS Ct
FROM employees
GROUP BY department;

-- For each city and department combination, find the total salary paid. Show only combinations whose total is above 100000, largest total first.
SELECT city,department,SUM(salary) as Total_Sal
FROM employees
GROUP BY city,department
HAVING SUM(salary) > 100000
ORDER BY Total_Sal DESC;