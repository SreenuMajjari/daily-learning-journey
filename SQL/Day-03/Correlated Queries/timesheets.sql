/*Correlated Queries*/

CREATE TABLE employees (emp_id INT PRIMARY KEY, emp_name VARCHAR(10), dept VARCHAR(10), salary INT, hire_date DATE);
CREATE TABLE timesheets (ts_id INT PRIMARY KEY, emp_id INT, work_date DATE, hours INT);

INSERT INTO employees VALUES
(1,'Aarav','IT',90000,'2019-03-01'),(2,'Bhavna','IT',75000,'2020-06-15'),
(3,'Chetan','IT',75000,'2021-01-10'),(4,'Divya','IT',60000,'2022-08-20'),
(5,'Eshan','HR',55000,'2018-11-05'),(6,'Farah','HR',48000,'2020-02-14'),
(7,'Gopal','HR',52000,'2021-09-30'),(8,'Hema','Finance',80000,'2017-04-12'),
(9,'Imran','Finance',70000,'2019-07-25'),(10,'Jaya','Finance',65000,'2022-01-18'),
(11,'Kiran','Sales',45000,'2021-05-03'),(12,'Lata','Sales',58000,'2020-10-09');

INSERT INTO timesheets VALUES
(1,1,'2025-11-03',8),(2,1,'2025-11-04',9),(3,1,'2025-11-05',7),(4,2,'2025-11-03',6),
(5,2,'2025-11-04',8),(6,2,'2025-11-06',7),(7,3,'2025-11-03',9),(8,3,'2025-11-05',8),
(9,4,'2025-11-04',5),(10,4,'2025-11-05',6),(11,4,'2025-11-07',7),(12,5,'2025-11-03',8),
(13,5,'2025-11-06',9),(14,6,'2025-11-04',7),(15,6,'2025-11-05',6),(16,7,'2025-11-03',8),
(17,7,'2025-11-07',10),(18,8,'2025-11-04',9),(19,8,'2025-11-05',8),(20,9,'2025-11-03',7),
(21,9,'2025-11-06',8),(22,10,'2025-11-05',6),(23,10,'2025-11-07',7),(24,11,'2025-11-04',8),
(25,11,'2025-11-06',9),(26,1,'2025-11-07',10);


/*
Show the employees who earn more than the average salary of their own department. 
Display the name, department and salary, highest first.
*/
SELECT e.emp_name, e.dept, e.salary
FROM employees e
WHERE e.salary > (SELECT AVG(e1.salary * 1.0)
                  FROM employees e1
                  WHERE e1.dept = e.dept)
ORDER BY e.salary DESC;

/*
For each department, show the highest-paid employee. 
Display the department, name and salary.
*/

SELECT e.dept,e.emp_name,e.salary
FROM employees e 
WHERE e.salary = (SELECT MAX(e1.salary * 1) FROM employees e1 WHERE e.dept = e1.dept);


/*
Show the employees who have the second-highest distinct salary in their department. 
Display the name, department and salary.
*/
-- It will give all employees who hold 3rd highest salary
SELECT e.emp_name, e.dept, e.salary
FROM employees e
WHERE (SELECT COUNT(DISTINCT e1.salary)
       FROM employees e1
       WHERE e1.dept = e.dept
         AND e1.salary > e.salary) = 1;

-- In this we are trying to put a condition to get only one with alphabetic order 
SELECT e.emp_name,e.dept,e.salary
FROM employees e 
WHERE (SELECT COUNT(DISTINCT e1.salary) 
      FROM employees e1 
      WHERE e.dept=e1.dept AND 
      e1.salary > e.salary)=2
AND 
e.emp_name = (SELECT MIN(e2.emp_name) FROM employees e2
WHERE e2.dept=e.dept AND e2.salary = e.salary);



/*
For each employee, show their most recent timesheet entry. 
Display the name, the work date and the hours. 
Employees with no entries shouldn’t appear.
*/
SELECT e.emp_name,t.work_date,t.hours
FROM employees e 
JOIN  timesheets t ON t.emp_id = e.emp_id
WHERE t.work_date = (SELECT MAX(t1.work_date) FROM timesheets t1 WHERE e.emp_id = t1.emp_id);

/*
Show the timesheet entries where the hours are above that 
employee’s own average hours.
Display the employee name, the work date and the hours.
*/
SELECT e.emp_name,t.work_date,t.hours
FROM employees e 
JOIN  timesheets t ON t.emp_id = e.emp_id
WHERE t.hours > (SELECT AVG(t1.hours) FROM timesheets t1 WHERE e.emp_id = t1.emp_id);