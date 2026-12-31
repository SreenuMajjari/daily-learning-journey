-- ============================================================================
-- SQL Practice Challenges (Part 2: Challenges #6 - #10)
-- Dialect: SQL Server (T-SQL)
-- ============================================================================


-- ============================================================================
-- Challenge #6: Find Duplicate Emails
-- Question: Find all duplicate email addresses appearing more than once
--           in the users table, along with their count.
-- ============================================================================

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    email VARCHAR(30)
);

INSERT INTO users (user_id, email)
VALUES
    (1, 'sreenu@gmail.com'),
    (2, 'rahul@gmail.com'),
    (3, 'arjun@gmail.com'),
    (4, 'sreenu@gmail.com'),
    (5, 'priya@gmail.com'),
    (6, 'rahul@gmail.com'),
    (7, 'kiran@gmail.com'),
    (8, 'arjun@gmail.com'),
    (9, 'sneha@gmail.com'),
    (10, 'sreenu@gmail.com'),
    (11, 'vijay@gmail.com'),
    (12, 'priya@gmail.com'),
    (13, 'anil@gmail.com'),
    (14, 'rahul@gmail.com'),
    (15, 'meena@gmail.com');

-- Approach 1: GROUP BY + HAVING (Simplest & Most Idiomatic)
SELECT
    email,
    COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- Approach 2: Using ROW_NUMBER()
-- Note: Filtering WHERE row_num > 1 skips the first occurrence of each email,
--       so we add +1 to COUNT(*) to get the true total count.
SELECT
    email,
    COUNT(*) + 1 AS duplicate_count
FROM (
    SELECT
        email,
        ROW_NUMBER() OVER (PARTITION BY email ORDER BY user_id ASC) AS row_num
    FROM users
) AS t
WHERE row_num > 1
GROUP BY email;


-- ============================================================================
-- Challenge #7: Month-over-Month Revenue Comparison
-- Question: Display each month_date, its revenue, and the previous month's
--           revenue using a window function.
-- ============================================================================

CREATE TABLE monthly_sales (
    month_date DATE,
    revenue DECIMAL(12, 2)
);

INSERT INTO monthly_sales (month_date, revenue)
VALUES
    ('2025-01-01', 45000),
    ('2025-02-01', 52000),
    ('2025-03-01', 48000),
    ('2025-04-01', 61000),
    ('2025-05-01', 58000),
    ('2025-06-01', 72000),
    ('2025-07-01', 68000),
    ('2025-08-01', 75000),
    ('2025-09-01', 71000),
    ('2025-10-01', 85000),
    ('2025-11-01', 90000),
    ('2025-12-01', 95000),
    ('2026-01-01', 88000),
    ('2026-02-01', 92000),
    ('2026-03-01', 87000),
    ('2026-04-01', 105000),
    ('2026-05-01', 98000),
    ('2026-06-01', 115000),
    ('2026-07-01', 110000),
    ('2026-08-01', 120000);

SELECT
    month_date,
    revenue,
    LAG(revenue) OVER (ORDER BY month_date) AS prev_month_revenue
FROM monthly_sales;


-- ============================================================================
-- Challenge #8: Top Earner (and Nth Highest Earner) per Department
-- Question: Find the employee(s) earning the highest salary in each department.
--           Include ties.
-- ============================================================================

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30),
    department VARCHAR(15),
    salary DECIMAL(10, 2)
);

INSERT INTO Employees (emp_id, emp_name, department, salary)
VALUES
    (1, 'Arjun', 'IT', 60000),
    (2, 'Rahul', 'HR', 45000),
    (3, 'Priya', 'Finance', 55000),
    (4, 'Sneha', 'IT', 75000),
    (5, 'Kiran', 'HR', 50000),
    (6, 'Vijay', 'Finance', 65000),
    (7, 'Anil', 'IT', 80000),
    (8, 'Meena', 'Sales', 40000),
    (9, 'Varun', 'Sales', 48000),
    (10, 'Divya', 'IT', 60000),
    (11, 'Ramesh', 'HR', 55000),
    (12, 'Pooja', 'Finance', 70000),
    (13, 'Suresh', 'Sales', 52000),
    (14, 'Neha', 'IT', 90000),
    (15, 'Manoj', 'HR', 45000),
    (16, 'Kavya', 'Finance', 60000),
    (17, 'Rohit', 'Sales', 65000),
    (18, 'Akhil', 'IT', 75000),
    (19, 'Swathi', 'HR', 60000),
    (20, 'Naveen', 'Finance', 80000),
    (21, 'Amit', 'IT', 60000),
    (22, 'Sanjay', 'IT', 75000),
    (23, 'Keerthi', 'HR', 45000),
    (24, 'Ajay', 'HR', 55000),
    (25, 'Ravi', 'Finance', 60000),
    (26, 'Deepak', 'Finance', 80000),
    (27, 'Harish', 'Sales', 48000),
    (28, 'Teja', 'Sales', 65000),
    (29, 'Rakesh', 'IT', 90000),
    (30, 'Lakshmi', 'HR', 60000);

-- Top Highest Earner per Department (Correlated Subquery)
SELECT
    e.department,
    e.emp_name,
    e.salary
FROM Employees e
WHERE e.salary = (
    SELECT MAX(e1.salary)
    FROM Employees e1
    WHERE e.department = e1.department
)
ORDER BY e.department;

-- Top Nth Highest Earner per Department (DENSE_RANK - replace 3 with N)
SELECT
    department,
    emp_name,
    salary
FROM (
    SELECT
        e.department,
        e.emp_name,
        e.salary,
        DENSE_RANK() OVER (PARTITION BY e.department ORDER BY e.salary DESC) AS rnk
    FROM Employees e
) AS t
WHERE rnk = 3;


-- ============================================================================
-- Challenge #9: Conditional Aggregation (Pivot-Style Summary)
-- Question: Show one row per customer_id with completed_total, pending_total,
--           and cancelled_count.
-- ============================================================================

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    status VARCHAR(15),
    amount DECIMAL(10, 2)
);

INSERT INTO Orders (order_id, customer_id, status, amount)
VALUES
    (1, 101, 'Completed', 5000),
    (2, 101, 'Pending', 2000),
    (3, 101, 'Cancelled', 1500),
    (4, 102, 'Completed', 3000),
    (5, 102, 'Completed', 4500),
    (6, 102, 'Pending', 2500),
    (7, 103, 'Cancelled', 1000),
    (8, 103, 'Pending', 3500),
    (9, 103, 'Completed', 6000),
    (10, 104, 'Completed', 7000),
    (11, 104, 'Cancelled', 2000),
    (12, 104, 'Cancelled', 3000),
    (13, 105, 'Pending', 1500),
    (14, 105, 'Pending', 2500),
    (15, 105, 'Completed', 8000),
    (16, 106, 'Cancelled', 1200),
    (17, 106, 'Completed', 4000),
    (18, 106, 'Pending', 1800),
    (19, 107, 'Completed', 5500),
    (20, 107, 'Completed', 2500),
    (21, 107, 'Cancelled', 1000),
    (22, 108, 'Pending', 3000),
    (23, 108, 'Cancelled', 2000),
    (24, 108, 'Completed', 6500),
    (25, 109, 'Completed', 9000),
    (26, 109, 'Pending', 4000),
    (27, 109, 'Pending', 1000),
    (28, 110, 'Cancelled', 2500),
    (29, 110, 'Cancelled', 1500),
    (30, 110, 'Completed', 7500);

SELECT
    customer_id,
    SUM(CASE WHEN status = 'Completed' THEN amount ELSE 0 END) AS completed_total,
    SUM(CASE WHEN status = 'Pending'   THEN amount ELSE 0 END) AS pending_total,
    COUNT(CASE WHEN status = 'Cancelled' THEN 1 END)           AS cancelled_count
FROM Orders
GROUP BY customer_id;


-- ============================================================================
-- Challenge #10: Consecutive Login Days (Gaps & Islands)
-- Question: Find all user_ids who logged in for at least 3 consecutive days.
-- ============================================================================

CREATE TABLE UserLogins (
    user_id INT,
    login_date DATE
);

INSERT INTO UserLogins (user_id, login_date)
VALUES
    -- User 101: 4 consecutive days
    (101, '2025-01-01'),
    (101, '2025-01-02'),
    (101, '2025-01-03'),
    (101, '2025-01-04'),
    -- User 102: Only 2 consecutive days
    (102, '2025-01-01'),
    (102, '2025-01-02'),
    (102, '2025-01-05'),
    -- User 103: 3 consecutive days
    (103, '2025-01-10'),
    (103, '2025-01-11'),
    (103, '2025-01-12'),
    (103, '2025-01-15'),
    -- User 104: No consecutive days
    (104, '2025-02-01'),
    (104, '2025-02-03'),
    (104, '2025-02-05'),
    (104, '2025-02-07'),
    -- User 105: 5 consecutive days
    (105, '2025-02-10'),
    (105, '2025-02-11'),
    (105, '2025-02-12'),
    (105, '2025-02-13'),
    (105, '2025-02-14'),
    -- User 106: Two separate consecutive sequences
    (106, '2025-03-01'),
    (106, '2025-03-02'),
    (106, '2025-03-03'),
    (106, '2025-03-10'),
    (106, '2025-03-11'),
    (106, '2025-03-12'),
    -- User 107: Exactly 2 consecutive days
    (107, '2025-03-05'),
    (107, '2025-03-06'),
    (107, '2025-03-09'),
    -- User 108: 3 consecutive days
    (108, '2025-04-01'),
    (108, '2025-04-02'),
    (108, '2025-04-03'),
    -- User 109: 4 consecutive days with a gap
    (109, '2025-04-01'),
    (109, '2025-04-02'),
    (109, '2025-04-03'),
    (109, '2025-04-10'),
    (109, '2025-04-11'),
    (109, '2025-04-12'),
    (109, '2025-04-13'),
    -- User 110: Only one login
    (110, '2025-05-01');

WITH GroupedLogins AS (
    SELECT
        user_id,
        login_date,
        DATEADD(DAY, -ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY login_date), login_date) AS grp
    FROM UserLogins
)
SELECT DISTINCT user_id
FROM GroupedLogins
GROUP BY user_id, grp
HAVING COUNT(*) >= 3;










































