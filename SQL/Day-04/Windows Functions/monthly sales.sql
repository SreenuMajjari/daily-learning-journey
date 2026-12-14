CREATE TABLE staff (staff_id INT PRIMARY KEY, staff_name VARCHAR(10), dept VARCHAR(10), salary INT);
CREATE TABLE monthly_sales (sale_id INT PRIMARY KEY, region VARCHAR(8), sale_month DATE, revenue INT);

INSERT INTO staff VALUES
(1,'Aarav','IT',90000),(2,'Bhavna','IT',75000),(3,'Chetan','IT',75000),(4,'Divya','IT',60000),
(5,'Eshan','IT',55000),(6,'Farah','IT',48000),
(7,'Gopal','HR',52000),(8,'Hema','HR',52000),(9,'Imran','HR',48000),(10,'Jaya','HR',45000),
(11,'Kiran','HR',40000),(12,'Zoya','HR',42000),
(13,'Lata','Finance',80000),(14,'Manav','Finance',70000),(15,'Nisha','Finance',70000),
(16,'Omkar','Finance',65000),(17,'Pooja','Finance',60000),(18,'Qasim','Finance',55000),
(19,'Aditya','Finance',52000),
(20,'Rohan','Sales',58000),(21,'Sneha','Sales',58000),(22,'Tarun','Sales',50000),
(23,'Uma','Sales',50000),(24,'Varun','Sales',50000),(25,'Wasim','Sales',42000),(26,'Yash','Sales',38000);

INSERT INTO monthly_sales VALUES
(1,'North','2025-01-01',100),(2,'North','2025-02-01',120),(3,'North','2025-03-01',110),
(4,'North','2025-04-01',130),(5,'North','2025-05-01',125),(6,'North','2025-06-01',140),
(7,'North','2025-07-01',150),
(8,'South','2025-01-01',90),(9,'South','2025-02-01',95),(10,'South','2025-03-01',105),
(11,'South','2025-04-01',100),(12,'South','2025-05-01',110),(13,'South','2025-06-01',108),
(14,'South','2025-07-01',120),
(15,'East','2025-01-01',80),(16,'East','2025-02-01',85),(17,'East','2025-03-01',82),
(18,'East','2025-04-01',90),(19,'East','2025-05-01',95),(20,'East','2025-06-01',93),
(21,'East','2025-07-01',100),
(22,'West','2025-01-01',70),(23,'West','2025-02-01',75),(24,'West','2025-03-01',78),
(25,'West','2025-04-01',76),(26,'West','2025-05-01',85),(27,'West','2025-06-01',90),
(28,'West','2025-07-01',88);

/*
Number every employee within their department by salary, highest first, 
with ties broken by name. Display the department, name, salary and the number, 
ordered by department and the number.
*/
SELECT dept,staff_name,salary,ROW_NUMBER() OVER(PARTITION BY dept ORDER BY salary DESC) as Rank
FROM staff;


/*
Show the name, department, salary, the RANK and the DENSE_RANK of 
every employee within their department, by salary. Order by department, 
then salary highest first, then name.
*/
SELECT staff_name,dept,salary,RANK() OVER(PARTITION BY dept ORDER BY salary DESC) as rnk,
                              DENSE_RANK() OVER(PARTITION BY dept ORDER BY salary DESC) as dense_rank 
FROM staff
ORDER BY dept,salary DESC,staff_name;

/*
Show the employees whose salary is in the top 2 distinct salary levels 
of their department. Display the department, name and salary, ordered by 
department and salary highest first. Everyone tied at a level is included.
*/
SELECT dept,staff_name,salary FROM (SELECT dept,staff_name,salary,
                                    DENSE_RANK() OVER(PARTITION BY dept ORDER BY salary DESC) as rnk 
                                    FROM staff
                                  ) t
WHERE rnk <=2
ORDER BY t.dept,t.salary DESC,t.staff_name;

-- Suppose i want top-2 distinct salaries from each department 
SELECT  DISTINCT dept,salary FROM (SELECT dept,staff_name,salary,
                                    DENSE_RANK() OVER(PARTITION BY dept ORDER BY salary DESC) as rnk 
                                    FROM staff
                                  ) t
WHERE rnk <=2
ORDER BY t.dept,t.salary DESC;

-- for the above same example i need the name also 
SELECT staff_name,dept,salary
FROM (SELECT staff_name,dept,salary,DENSE_RANK() OVER(PARTITION BY dept ORDER BY salary DESC) as dense_rnk,
                                    RANK() OVER(PARTITION BY dept,salary ORDER BY staff_name DESC) as rnk 
      FROM staff) t 
WHERE dense_rnk <= 2 AND rnk =1
ORDER BY dept,salary DESC,staff_name;

/*
For each region, show the month, the revenue and the running total of revenue 
from the first month up to that month. Order by region and month.
*/
SELECT region,MONTH(sale_month) as Mnth,revenue,
      SUM(revenue) OVER(PARTITION BY region ORDER BY Month(sale_month)
                          
                          ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) as Running_Total
FROM monthly_sales
ORDER BY region,MONTH(sale_month);

/*
Show the months where a region's revenue was lower than in its previous month. 
Display the region, the month, the revenue and the previous month's revenue, 
ordered by region and month.
*/
SELECT t.region,t.Mnth,t.revenue,t.Previous_Month_Rve
FROM  (SELECT region,Month(sale_month) AS Mnth,revenue,
          LAG(revenue) OVER(PARTITION BY region ORDER BY sale_month) as Previous_Month_Rve
          FROM  monthly_sales
      ) t 
WHERE t.Previous_Month_Rve > revenue
ORDER BY t.region,t.Mnth;
