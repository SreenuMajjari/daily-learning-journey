-- ============================================================================
-- SQL Practice Challenges (Part 4: Challenges #16 - #20)
-- Dialect: SQL Server (T-SQL)
-- ============================================================================


-- ============================================================================
-- Challenge #16: 7-Day Rolling Average Revenue
-- Question: Display each sale_date, its amount, and the 7-day rolling average
--           (current day + 6 preceding days), rounded to 2 decimal places.
-- ============================================================================

CREATE TABLE DailySales (
    sale_date DATE,
    amount DECIMAL(10, 2)
);

INSERT INTO DailySales (sale_date, amount)
VALUES
    ('2025-01-01', 100.00),
    ('2025-01-02', 150.00),
    ('2025-01-03', 200.00),
    ('2025-01-04', 120.00),
    ('2025-01-05', 180.00),
    ('2025-01-06', 250.00),
    ('2025-01-07', 300.00),
    ('2025-01-08', 220.00),
    ('2025-01-09', 170.00),
    ('2025-01-10', 190.00),
    ('2025-01-11', 210.00),
    ('2025-01-12', 260.00),
    ('2025-01-13', 280.00),
    ('2025-01-14', 310.00);

SELECT
    sale_date,
    amount,
    CAST(
        AVG(amount) OVER (
            ORDER BY sale_date ASC
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS DECIMAL(10, 2)
    ) AS rolling_7day_avg
FROM DailySales
ORDER BY sale_date;


-- ============================================================================
-- Challenge #17: First Order vs. Latest Order per Customer
-- Question: Return one row per customer_id showing first_order_date,
--           first_order_amount, latest_order_date, and latest_order_amount.
--           Break ties on order_date using order_id.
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
    (1, 101, '2025-01-05', 500.00),
    (2, 101, '2025-01-10', 750.00),
    (3, 101, '2025-01-15', 300.00),
    (4, 101, '2025-01-15', 900.00),
    -- Customer 102
    (5, 102, '2025-02-01', 1200.00),
    (6, 102, '2025-02-08', 800.00),
    (7, 102, '2025-02-20', 1500.00),
    -- Customer 103
    (8, 103, '2025-03-03', 450.00),
    -- Customer 104
    (9, 104, '2025-04-01', 600.00),
    (10, 104, '2025-04-05', 950.00),
    (11, 104, '2025-04-05', 1100.00),
    -- Customer 105
    (12, 105, '2025-05-10', 2000.00),
    (13, 105, '2025-05-15', 1800.00);

SELECT DISTINCT
    customer_id,
    FIRST_VALUE(order_date) OVER (
        PARTITION BY customer_id
        ORDER BY order_date ASC, order_id ASC
    ) AS first_order_date,
    FIRST_VALUE(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date ASC, order_id ASC
    ) AS first_order_amount,
    FIRST_VALUE(order_date) OVER (
        PARTITION BY customer_id
        ORDER BY order_date DESC, order_id DESC
    ) AS latest_order_date,
    FIRST_VALUE(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date DESC, order_id DESC
    ) AS latest_order_amount
FROM Orders
ORDER BY customer_id;


-- ============================================================================
-- Challenge #18: Customers Who Bought Both Product A and Product B
-- Question: Find all customer_ids who have purchased BOTH 'Laptop' and 'Mouse'
--           (at least once each).
-- ============================================================================

CREATE TABLE Purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    purchase_date DATE
);

INSERT INTO Purchases (purchase_id, customer_id, product_name, purchase_date)
VALUES
    -- Customer 101: Bought both Laptop and Mouse
    (1, 101, 'Laptop', '2025-01-05'),
    (2, 101, 'Mouse', '2025-01-08'),
    -- Customer 102: Bought Laptop twice, but no Mouse
    (3, 102, 'Laptop', '2025-01-10'),
    (4, 102, 'Laptop', '2025-01-15'),
    -- Customer 103: Bought Mouse twice, but no Laptop
    (5, 103, 'Mouse', '2025-01-12'),
    (6, 103, 'Mouse', '2025-01-18'),
    -- Customer 104: Bought both, multiple times
    (7, 104, 'Laptop', '2025-02-01'),
    (8, 104, 'Mouse', '2025-02-03'),
    (9, 104, 'Laptop', '2025-02-10'),
    (10, 104, 'Mouse', '2025-02-15'),
    -- Customer 105: Bought neither
    (11, 105, 'Keyboard', '2025-02-05'),
    (12, 105, 'Monitor', '2025-02-09'),
    -- Customer 106: Bought both on different dates
    (13, 106, 'Laptop', '2025-03-01'),
    (14, 106, 'Keyboard', '2025-03-05'),
    (15, 106, 'Mouse', '2025-03-12'),
    -- Customer 107: Bought Laptop only
    (16, 107, 'Laptop', '2025-03-15');

SELECT customer_id
FROM Purchases
GROUP BY customer_id
HAVING COUNT(CASE WHEN product_name = 'Laptop' THEN 1 END) >= 1
   AND COUNT(CASE WHEN product_name = 'Mouse'  THEN 1 END) >= 1;


-- ============================================================================
-- Challenge #19: Recursive Hierarchy — Employees & Management Chain
-- Question: Display each employee's emp_id, emp_name, hierarchy level, and
--           full reporting chain using a recursive CTE.
-- ============================================================================

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT NULL,
    FOREIGN KEY (manager_id) REFERENCES Employees(emp_id)
);

INSERT INTO Employees (emp_id, emp_name, manager_id)
VALUES
    -- Top-level executives
    (1, 'Arjun', NULL),
    (2, 'Priya', NULL),
    -- Level 2: Direct reports
    (3, 'Rahul', 1),
    (4, 'Kiran', 1),
    (5, 'Meera', 2),
    (6, 'Vikram', 2),
    -- Level 3
    (7, 'Sneha', 3),
    (8, 'Ravi', 3),
    (9, 'Anjali', 5),
    (10, 'Varun', 6),
    -- Level 4
    (11, 'Karthik', 7),
    (12, 'Divya', 9);

WITH EmployeeHierarchy AS (
    -- Anchor query: top-level executives
    SELECT
        emp_id,
        emp_name,
        1 AS level,
        CAST(emp_name AS VARCHAR(MAX)) AS reporting_chain
    FROM Employees
    WHERE manager_id IS NULL

    UNION ALL

    -- Recursive query: direct reports
    SELECT
        e.emp_id,
        e.emp_name,
        eh.level + 1,
        CAST(eh.reporting_chain + ' -> ' + e.emp_name AS VARCHAR(MAX))
    FROM Employees e
    INNER JOIN EmployeeHierarchy eh
        ON e.manager_id = eh.emp_id
)
SELECT
    emp_id,
    emp_name,
    level,
    reporting_chain
FROM EmployeeHierarchy
ORDER BY level, reporting_chain;


-- ============================================================================
-- Challenge #20: Next-Day Retention Rate
-- Question: For each login_date, calculate active_users, retained_next_day,
--           and retention_pct rounded to 2 decimal places.
-- ============================================================================

CREATE TABLE UserLogins (
    user_id INT,
    login_date DATE,
    PRIMARY KEY (user_id, login_date)
);

INSERT INTO UserLogins (user_id, login_date)
VALUES
    -- January 1
    (101, '2025-01-01'),
    (102, '2025-01-01'),
    (103, '2025-01-01'),
    (104, '2025-01-01'),
    -- January 2
    (101, '2025-01-02'),
    (102, '2025-01-02'),
    (104, '2025-01-02'),
    -- January 3
    (101, '2025-01-03'),
    (103, '2025-01-03'),
    (104, '2025-01-03'),
    (105, '2025-01-03'),
    -- January 4
    (101, '2025-01-04'),
    (105, '2025-01-04'),
    -- January 5
    (102, '2025-01-05'),
    (103, '2025-01-05'),
    (105, '2025-01-05'),
    -- January 6
    (102, '2025-01-06'),
    (105, '2025-01-06'),
    -- January 7
    (101, '2025-01-07'),
    (102, '2025-01-07'),
    (103, '2025-01-07'),
    (104, '2025-01-07'),
    (105, '2025-01-07');

WITH NextLogin AS (
    SELECT
        user_id,
        login_date,
        LEAD(login_date) OVER (
            PARTITION BY user_id
            ORDER BY login_date ASC
        ) AS next_login_date
    FROM UserLogins
)
SELECT
    login_date,
    COUNT(*) AS active_users,
    SUM(
        CASE
            WHEN next_login_date = DATEADD(DAY, 1, login_date) THEN 1
            ELSE 0
        END
    ) AS retained_next_day,
    CAST(
        SUM(
            CASE
                WHEN next_login_date = DATEADD(DAY, 1, login_date) THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10, 2)
    ) AS retention_pct
FROM NextLogin
GROUP BY login_date
ORDER BY login_date;