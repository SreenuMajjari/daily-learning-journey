-- CREATE TABLE sales_items (item_id INT PRIMARY KEY, category VARCHAR(12), product VARCHAR(15), amount INT);
-- CREATE TABLE monthly_revenue (rev_id INT PRIMARY KEY, month_date DATE, revenue INT);
-- CREATE TABLE logins (login_id INT PRIMARY KEY, user_name VARCHAR(10), login_date DATE);
-- CREATE TABLE contacts (contact_id INT PRIMARY KEY, full_name VARCHAR(12), email VARCHAR(20));

INSERT INTO sales_items VALUES
(1,'Electronics','Laptop',12000),(2,'Electronics','Phone',8500),(3,'Electronics','Tablet',15000),
(4,'Electronics','Camera',4000),(5,'Electronics','Speaker',6500),
(6,'Grocery','Rice',1200),(7,'Grocery','Oil',800),(8,'Grocery','Flour',950),
(9,'Grocery','Tea',1500),(10,'Grocery','Sugar',700),(11,'Grocery','Spices',1100),
(12,'Clothing','Jacket',3000),(13,'Clothing','Jeans',2500),(14,'Clothing','Shirt',4500),
(15,'Clothing','Scarf',1800),(16,'Clothing','Shoes',2200),
(17,'Toys','Puzzle',1500),(18,'Toys','Robot',2000),(19,'Toys','Blocks',900),
(20,'Toys','Drone',2600),(21,'Toys','Doll',1300),
(22,'Books','Novel',600),(23,'Books','Atlas',450),(24,'Books','Comic',800),
(25,'Books','Guide',700),(26,'Books','Diary',550);

INSERT INTO monthly_revenue VALUES
(1,'2024-01-01',100),(2,'2024-02-01',105),(3,'2024-03-01',110),(4,'2024-04-01',108),
(5,'2024-05-01',115),(6,'2024-06-01',120),(7,'2024-07-01',118),(8,'2024-08-01',125),
(9,'2024-09-01',130),(10,'2024-10-01',128),(11,'2024-11-01',135),(12,'2024-12-01',140),
(13,'2025-01-01',110),(14,'2025-02-01',112),(15,'2025-03-01',120),(16,'2025-04-01',115),
(17,'2025-05-01',125),(18,'2025-06-01',130),(19,'2025-07-01',128),(20,'2025-08-01',140),
(21,'2025-09-01',138),(22,'2025-10-01',145),(23,'2025-11-01',150),(24,'2025-12-01',160);

INSERT INTO logins VALUES
(1,'Anaya','2025-12-01'),(2,'Anaya','2025-12-02'),(3,'Anaya','2025-12-03'),(4,'Anaya','2025-12-05'),
(5,'Anaya','2025-12-06'),(6,'Anaya','2025-12-08'),(7,'Anaya','2025-12-09'),(8,'Anaya','2025-12-10'),
(9,'Anaya','2025-12-11'),
(10,'Bharat','2025-12-02'),(11,'Bharat','2025-12-03'),(12,'Bharat','2025-12-04'),(13,'Bharat','2025-12-05'),
(14,'Bharat','2025-12-06'),(15,'Bharat','2025-12-07'),(16,'Bharat','2025-12-10'),
(17,'Charu','2025-12-01'),(18,'Charu','2025-12-03'),(19,'Charu','2025-12-05'),(20,'Charu','2025-12-07'),
(21,'Charu','2025-12-09'),
(22,'Dhruv','2025-12-04'),(23,'Dhruv','2025-12-05'),(24,'Dhruv','2025-12-06'),(25,'Dhruv','2025-12-07'),
(26,'Dhruv','2025-12-08'),(27,'Dhruv','2025-12-12'),(28,'Dhruv','2025-12-13');

INSERT INTO contacts VALUES
(1,'Asha','asha@mail.com'),(2,'Ravi','ravi@mail.com'),(3,'Meera','meera@mail.com'),
(4,'Asha K','asha@mail.com'),(5,'Kiran','kiran@mail.com'),(6,'Sneha','sneha@mail.com'),
(7,'Ravi S','ravi@mail.com'),(8,'Arjun','arjun@mail.com'),(9,'Divya','divya@mail.com'),
(10,'Meera R','meera@mail.com'),(11,'Farhan','farhan@mail.com'),(12,'Pooja','pooja@mail.com'),
(13,'Asha Kumar','asha@mail.com'),(14,'Vikram','vikram@mail.com'),(15,'Neha','neha@mail.com'),
(16,'Rohit','rohit@mail.com'),(17,'Tara','tara@mail.com'),(18,'Kiran P','kiran@mail.com'),
(19,'Uma','uma@mail.com'),(20,'Yash','yash@mail.com'),(21,'Zoya','zoya@mail.com'),
(22,'Isha','isha@mail.com'),(23,'Gopal','gopal@mail.com'),(24,'Hari','hari@mail.com'),
(25,'Jai','jai@mail.com'),(26,'Lata','lata@mail.com');



/*
For each category in sales_items, show the total sales, its rank by total (highest first) 
and its share of the grand total with 2 decimals. Order by rank.
*/
SELECT category,SUM(amount) as Total,RANK() OVER(ORDER BY SUM(amount) DESC) as Rank_Highest,
        CAST(SUM(amount) * 100.0/SUM(SUM(amount)) OVER() AS DECIMAL(5,2)) as Share_catgeory
FROM sales_items
GROUP BY category
ORDER BY Rank_Highest;
/*
For every month in monthly_revenue, show the revenue, the revenue of the same month in
the previous year, and the growth percentage with 2 decimals. Months with no previous 
year show NULL. Order by month.
*/
SELECT t.month_date, t.revenue, t.prev_year_revenue,
       CAST((t.revenue - t.prev_year_revenue) * 100.0 / t.prev_year_revenue AS DECIMAL(8,2)) AS growth_pct
FROM (SELECT month_date, revenue,
             LAG(revenue, 12) OVER (ORDER BY month_date) AS prev_year_revenue
      FROM monthly_revenue) t
ORDER BY t.month_date;
/*
For each user in logins, show their longest streak of consecutive login days:
the start date, the end date and the number of days. If two streaks are equally long, 
show the earlier one. Order by user.
*/
SELECT t.user_name,
       MIN(t.login_date) AS start_date,
       MAX(t.login_date) AS end_date,
       COUNT(*) AS days
FROM (SELECT user_name, login_date,
             DATEADD(day, -ROW_NUMBER() OVER (PARTITION BY user_name ORDER BY login_date), login_date) AS grp
      FROM logins) t
GROUP BY t.user_name, t.grp
ORDER BY t.user_name, start_date;

/*
Show the contacts that are repeats: rows whose email already appeared on a row with 
a smaller contact_id. Display the id, name, email and which occurrence it is (2 for 
the second time, 3 for the third). Order by id.
*/
SELECT t.contact_id as id,full_name as Full_Name,t.occ
FROM (SELECT contact_id,email,full_name,ROW_NUMBER() OVER(PARTITION BY email ORDER BY contact_id) as occ 
      FROM contacts) t 
where t.occ >1
ORDER BY t.contact_id;

/*
For each employee in staff, show the department, name, salary and the percentage of 
employees in the same department who earn the same or less, with 2 decimals. 
Order by department, then salary highest first, then name.
*/
SELECT dept, full_name, salary,
       CAST(CUME_DIST() OVER(PARTITION BY dept ORDER BY salary ASC) * 100.0 AS DECIMAL(5,2)) AS Perc
FROM staff
ORDER BY dept, salary DESC, full_name;

/*
Show each department's median salary (the middle value, or the average of the two 
middle values when the count is even). One row per department, ordered by department.
*/
SELECT DISTINCT dept,PERCENTILE_CONT(0.5) WITHIN GROUP(ORDER BY salary) OVER(PARTITION BY dept) as media
FROM staff
ORDER BY dept;
/* When we use PERCENTILE_CONT we can't use the group by so use distintc in the SELECT statement itself or write another query to group by
*/
/*
For the Lions players in players, ordered by runs highest first, show each player's 
runs with two running totals: one with the default frame and one with an explicit 
frame from the first row to the current row.

Reminders:
*/
/*
Here explicit frame means, even if there are same values in the runs add from top value to curr sum to curr cell
While default fram means even if there are same values in two rows (runs same with multiple cells it gives same values to all multiple cells and the value we are given is added of all multiple values)
*/
SELECT player_name,runs,SUM(runs) OVER(ORDER BY runs DESC) as Running Total,
                        SUM(runs) OVER(ORDER BY runs DESC ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) as Fist_Last_Row
FROM players
WHERE team='Lions'
ORDER BY runs DESC;
