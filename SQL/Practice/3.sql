-- ============================================================================
-- SQL Practice Challenges (Part 3: Challenges #11 - #15)
-- Dialect: SQL Server (T-SQL)
-- ============================================================================


-- ============================================================================
-- Challenge #11: Safe Filtering with NULLs (NOT IN Trap)
-- Question: Find all emp_names who are NOT managers of anyone.
--           (Handles NULL values in manager_id safely using NOT EXISTS.)
-- ============================================================================

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(15),
    manager_id INT NULL
);

INSERT INTO Employees (emp_id, emp_name, manager_id)
VALUES
    (1, 'Arjun', NULL),
    (2, 'Rahul', 1),
    (3, 'Priya', 1),
    (4, 'Sneha', 2),
    (5, 'Kiran', 2),
    (6, 'Vijay', 3),
    (7, 'Meena', 3),
    (8, 'Anil', NULL),
    (9, 'Varun', 4),
    (10, 'Divya', 4),
    (11, 'Ramesh', 5),
    (12, 'Pooja', 5),
    (13, 'Suresh', NULL),
    (14, 'Kavya', 8),
    (15, 'Rohit', 8),
    (16, 'Akhil', 6),
    (17, 'Swathi', 6),
    (18, 'Naveen', 10),
    (19, 'Deepak', NULL),
    (20, 'Lakshmi', 12);

SELECT e.emp_name
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees e1
    WHERE e.emp_id = e1.manager_id
);


-- ============================================================================
-- Challenge #12: Multi-Year Month-over-Month Growth %
-- Question: Show month_date, revenue, prev_month_revenue, and mom_growth_pct
--           rounded to 2 decimal places across multiple years, avoiding
--           division-by-zero errors.
-- ============================================================================

CREATE TABLE MonthlySales (
    month_date DATE,
    revenue DECIMAL(12, 2)
);

INSERT INTO MonthlySales (month_date, revenue)
VALUES
    -- 2024
    ('2024-10-01', 40000),
    ('2024-11-01', 45000),
    ('2024-12-01', 50000),
    -- 2025
    ('2025-01-01', 55000),
    ('2025-02-01', 60000),
    ('2025-03-01', 0),
    ('2025-04-01', 65000),
    ('2025-05-01', 70000),
    ('2025-06-01', 68000),
    ('2025-07-01', 75000),
    ('2025-08-01', 75000),
    ('2025-09-01', 82000),
    ('2025-10-01', 78000),
    ('2025-11-01', 90000),
    ('2025-12-01', 95000),
    -- 2026
    ('2026-01-01', 100000),
    ('2026-02-01', 105000),
    ('2026-03-01', 0),
    ('2026-04-01', 110000),
    ('2026-05-01', 108000),
    ('2026-06-01', 120000),
    ('2026-07-01', 125000),
    ('2026-08-01', 125000),
    ('2026-09-01', 130000),
    ('2026-10-01', 120000),
    ('2026-11-01', 140000),
    ('2026-12-01', 150000);

SELECT
    month_date,
    revenue,
    prev_month_revenue,
    CAST(
        (revenue - prev_month_revenue) * 100.0 / NULLIF(prev_month_revenue, 0)
        AS DECIMAL(10, 2)
    ) AS mom_growth_pct
FROM (
    SELECT
        month_date,
        revenue,
        LAG(revenue) OVER (ORDER BY month_date) AS prev_month_revenue
    FROM MonthlySales
) AS t
ORDER BY month_date;


-- ============================================================================
-- Challenge #13: Top 2 Most Recent Orders per Customer
-- Question: Find the 2 most recent orders for each customer_id.
--           Break ties on order_date using the higher order_id.
-- ============================================================================

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10, 2)
);

INSERT INTO Orders (order_id, customer_id, order_date, amount)
VALUES
    -- Customer 101
    (1, 101, '2025-01-10', 5000),
    (2, 101, '2025-02-15', 3000),
    (3, 101, '2025-03-20', 4500),
    (4, 101, '2025-03-20', 6000),
    (5, 101, '2025-04-05', 7000),
    -- Customer 102
    (6, 102, '2025-01-05', 2500),
    (7, 102, '2025-02-10', 4000),
    (8, 102, '2025-02-10', 5500),
    (9, 102, '2025-03-15', 6500),
    -- Customer 103
    (10, 103, '2025-01-12', 1500),
    (11, 103, '2025-02-18', 3500),
    (12, 103, '2025-03-25', 5000),
    -- Customer 104
    (13, 104, '2025-04-01', 8000),
    (14, 104, '2025-04-01', 9000),
    (15, 104, '2025-04-10', 7500),
    (16, 104, '2025-04-15', 10000),
    -- Customer 105
    (17, 105, '2025-01-20', 2000),
    -- Customer 106
    (18, 106, '2025-02-01', 3000),
    (19, 106, '2025-02-15', 4500),
    (20, 106, '2025-02-15', 6000),
    (21, 106, '2025-03-01', 7000),
    (22, 106, '2025-03-10', 8500),
    -- Customer 107
    (23, 107, '2025-01-05', 4000),
    (24, 107, '2025-01-10', 5000),
    (25, 107, '2025-01-15', 6000),
    -- Customer 108
    (26, 108, '2025-05-01', 9000),
    (27, 108, '2025-05-05', 10000),
    (28, 108, '2025-05-05', 11000);

SELECT
    customer_id,
    order_id,
    order_date,
    amount
FROM (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC, order_id DESC
        ) AS rn
    FROM Orders
) AS t
WHERE rn <= 2
ORDER BY customer_id, order_date DESC, order_id DESC;


-- ============================================================================
-- Challenge #14: Year-to-Date (YTD) Running Total
-- Question: Calculate the Year-to-Date running total (ytd_total) for each
--           region, resetting back to 0 at the start of every calendar year.
-- ============================================================================

CREATE TABLE DailySales (
    sale_date DATE,
    region VARCHAR(50),
    amount DECIMAL(12, 2)
);

INSERT INTO DailySales (sale_date, region, amount)
VALUES
    -- 2025: North
    ('2025-01-01', 'North', 5000),
    ('2025-01-05', 'North', 3000),
    ('2025-01-10', 'North', 4500),
    ('2025-02-01', 'North', 6000),
    ('2025-02-15', 'North', 2500),
    ('2025-03-01', 'North', 7000),
    ('2025-03-10', 'North', 4000),
    -- 2025: South
    ('2025-01-02', 'South', 4000),
    ('2025-01-08', 'South', 5500),
    ('2025-01-15', 'South', 3500),
    ('2025-02-05', 'South', 6500),
    ('2025-02-20', 'South', 3000),
    ('2025-03-05', 'South', 8000),
    ('2025-03-15', 'South', 4500),
    -- 2025: East
    ('2025-01-03', 'East', 2500),
    ('2025-01-12', 'East', 4000),
    ('2025-02-02', 'East', 5000),
    ('2025-02-18', 'East', 3500),
    ('2025-03-08', 'East', 6000),
    -- 2025: West
    ('2025-01-04', 'West', 6000),
    ('2025-01-14', 'West', 4500),
    ('2025-02-10', 'West', 7000),
    ('2025-02-25', 'West', 3000),
    ('2025-03-12', 'West', 5500),
    -- 2026: North
    ('2026-01-01', 'North', 8000),
    ('2026-01-05', 'North', 4000),
    ('2026-01-15', 'North', 6500),
    ('2026-02-01', 'North', 7500),
    ('2026-02-10', 'North', 3000),
    ('2026-03-01', 'North', 9000),
    -- 2026: South
    ('2026-01-02', 'South', 6000),
    ('2026-01-10', 'South', 4500),
    ('2026-01-20', 'South', 7000),
    ('2026-02-05', 'South', 5500),
    ('2026-02-15', 'South', 8000),
    ('2026-03-05', 'South', 3500),
    -- 2026: East
    ('2026-01-03', 'East', 5000),
    ('2026-01-12', 'East', 3000),
    ('2026-02-02', 'East', 6500),
    ('2026-02-20', 'East', 4500),
    ('2026-03-10', 'East', 7000),
    -- 2026: West
    ('2026-01-04', 'West', 7500),
    ('2026-01-14', 'West', 5000),
    ('2026-02-10', 'West', 6000),
    ('2026-02-25', 'West', 8500),
    ('2026-03-12', 'West', 4000);

SELECT
    region,
    sale_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY region, YEAR(sale_date)
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS ytd_total
FROM DailySales
ORDER BY region, sale_date;


-- ============================================================================
-- Challenge #15: Longest Consecutive Streak per User (Gaps & Islands Level 2)
-- Question: Return each user_id, their longest consecutive login streak
--           (longest_streak), streak_start, and streak_end.
-- ============================================================================

CREATE TABLE UserLogins (
    user_id INT,
    login_date DATE
);

INSERT INTO UserLogins (user_id, login_date)
VALUES
    -- User 101: Longest streak = 5 days
    (101, '2025-01-01'),
    (101, '2025-01-02'),
    (101, '2025-01-03'),
    (101, '2025-01-04'),
    (101, '2025-01-05'),
    (101, '2025-01-10'),
    (101, '2025-01-11'),
    -- User 102: Two separate streaks of 3 and 4 days
    (102, '2025-01-01'),
    (102, '2025-01-02'),
    (102, '2025-01-03'),
    (102, '2025-01-10'),
    (102, '2025-01-11'),
    (102, '2025-01-12'),
    (102, '2025-01-13'),
    -- User 103: Only 2 consecutive days
    (103, '2025-02-01'),
    (103, '2025-02-02'),
    (103, '2025-02-05'),
    (103, '2025-02-10'),
    -- User 104: Longest streak = 7 days
    (104, '2025-02-01'),
    (104, '2025-02-02'),
    (104, '2025-02-03'),
    (104, '2025-02-04'),
    (104, '2025-02-05'),
    (104, '2025-02-06'),
    (104, '2025-02-07'),
    (104, '2025-02-15'),
    -- User 105: Multiple streaks, longest = 4 days
    (105, '2025-03-01'),
    (105, '2025-03-02'),
    (105, '2025-03-03'),
    (105, '2025-03-04'),
    (105, '2025-03-10'),
    (105, '2025-03-11'),
    (105, '2025-03-15'),
    (105, '2025-03-16'),
    -- User 106: Longest streak = 10 days
    (106, '2025-03-01'),
    (106, '2025-03-02'),
    (106, '2025-03-03'),
    (106, '2025-03-04'),
    (106, '2025-03-05'),
    (106, '2025-03-06'),
    (106, '2025-03-07'),
    (106, '2025-03-08'),
    (106, '2025-03-09'),
    (106, '2025-03-10'),
    -- User 107: Only one login
    (107, '2025-04-01'),
    -- User 108: Two streaks of equal length (3 days)
    (108, '2025-04-01'),
    (108, '2025-04-02'),
    (108, '2025-04-03'),
    (108, '2025-04-10'),
    (108, '2025-04-11'),
    (108, '2025-04-12'),
    -- User 109: Longest streak = 5 days
    (109, '2025-05-01'),
    (109, '2025-05-02'),
    (109, '2025-05-03'),
    (109, '2025-05-04'),
    (109, '2025-05-05'),
    (109, '2025-05-15'),
    (109, '2025-05-16'),
    -- User 110: Longest streak = 6 days
    (110, '2025-06-01'),
    (110, '2025-06-02'),
    (110, '2025-06-03'),
    (110, '2025-06-04'),
    (110, '2025-06-05'),
    (110, '2025-06-06');

WITH GroupedLogins AS (
    SELECT
        user_id,
        login_date,
        DATEADD(
            DAY,
            -ROW_NUMBER() OVER (
                PARTITION BY user_id
                ORDER BY login_date
            ),
            login_date
        ) AS groupedlogins
    FROM UserLogins
),
StreakWise AS (
    SELECT
        user_id,
        MIN(login_date) AS streak_start,
        MAX(login_date) AS streak_end,
        COUNT(*)        AS longest_streak
    FROM GroupedLogins
    GROUP BY user_id, groupedlogins
),
RankedStreaks AS (
    SELECT
        user_id,
        streak_start,
        streak_end,
        longest_streak,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY longest_streak DESC, streak_end DESC
        ) AS rnk
    FROM StreakWise
)
SELECT
    user_id,
    streak_start,
    streak_end,
    longest_streak
FROM RankedStreaks
WHERE rnk = 1
ORDER BY user_id ASC;