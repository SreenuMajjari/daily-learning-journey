-- ============================================================================
-- SQL Practice Challenges (Part 6: Challenges #26 - #30)
-- Dialect: SQL Server (T-SQL)
-- ============================================================================


-- ============================================================================
-- Challenge #26: Pivot Monthly Revenue into Quarterly Columns
-- Question: Return one row per sale_year with Q1, Q2, Q3, and Q4 revenue
--           columns, displaying 0 when a quarter has no rows.
-- ============================================================================

CREATE TABLE MonthlySales (
    sale_year INT,
    sale_month INT,
    revenue DECIMAL(12, 2)
);

INSERT INTO MonthlySales (sale_year, sale_month, revenue)
VALUES
    -- 2024
    (2024, 1, 10000),
    (2024, 2, 12000),
    (2024, 3, 15000),
    (2024, 4, 18000),
    (2024, 5, 20000),
    (2024, 6, 22000),
    (2024, 7, 25000),
    (2024, 8, 27000),
    (2024, 9, 30000),
    (2024, 10, 32000),
    (2024, 11, 35000),
    (2024, 12, 40000),
    -- 2025 (Q4 missing)
    (2025, 1, 14000),
    (2025, 2, 16000),
    (2025, 3, 18000),
    (2025, 4, 21000),
    (2025, 5, 23000),
    (2025, 6, 25000),
    (2025, 7, 28000),
    (2025, 8, 30000),
    (2025, 9, 33000),
    -- 2026 (some quarters have missing months; Q3 missing)
    (2026, 1, 11000),
    (2026, 2, 13000),
    (2026, 4, 17000),
    (2026, 5, 19000),
    (2026, 10, 31000),
    (2026, 12, 36000);

SELECT
    sale_year,
    ISNULL([Q1], 0) AS Q1,
    ISNULL([Q2], 0) AS Q2,
    ISNULL([Q3], 0) AS Q3,
    ISNULL([Q4], 0) AS Q4
FROM (
    SELECT
        sale_year,
        CASE
            WHEN sale_month IN (1, 2, 3) THEN 'Q1'
            WHEN sale_month IN (4, 5, 6) THEN 'Q2'
            WHEN sale_month IN (7, 8, 9) THEN 'Q3'
            ELSE 'Q4'
        END AS sale_quarter,
        revenue
    FROM MonthlySales
) AS source_data
PIVOT (
    SUM(revenue)
    FOR sale_quarter IN ([Q1], [Q2], [Q3], [Q4])
) AS pvt
ORDER BY sale_year;


-- ============================================================================
-- Challenge #27: Find Exact Duplicate Emails (Keep the Original)
-- Question: Return duplicate user rows to remove, keeping only the earliest
--           signup (smallest created_at, tie-break by smallest user_id).
-- ============================================================================

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    email VARCHAR(100),
    created_at DATETIME
);

INSERT INTO Users (user_id, email, created_at)
VALUES
    -- Duplicate email: keep user_id 1
    (1, 'arjun@gmail.com', '2025-01-01 09:00:00'),
    (2, 'arjun@gmail.com', '2025-01-03 10:00:00'),
    (3, 'arjun@gmail.com', '2025-01-02 08:00:00'),
    -- Duplicate email: same timestamp, keep smallest user_id (4)
    (4, 'rahul@gmail.com', '2025-02-01 10:00:00'),
    (5, 'rahul@gmail.com', '2025-02-01 10:00:00'),
    (6, 'rahul@gmail.com', '2025-02-05 12:00:00'),
    -- Unique email
    (7, 'sneha@gmail.com', '2025-03-01 11:00:00'),
    -- Duplicate email: keep user_id 8
    (8, 'priya@gmail.com', '2025-04-01 08:00:00'),
    (9, 'priya@gmail.com', '2025-04-03 09:00:00'),
    -- Another unique email
    (10, 'kiran@gmail.com', '2025-05-01 10:00:00'),
    -- Duplicate email: keep user_id 11
    (11, 'meera@gmail.com', '2025-06-01 07:00:00'),
    (12, 'meera@gmail.com', '2025-06-01 09:00:00'),
    (13, 'meera@gmail.com', '2025-06-02 10:00:00');

SELECT
    user_id,
    email,
    created_at
FROM (
    SELECT
        user_id,
        email,
        created_at,
        ROW_NUMBER() OVER (
            PARTITION BY email
            ORDER BY created_at ASC, user_id ASC
        ) AS row_num
    FROM Users
) AS t
WHERE row_num > 1
ORDER BY user_id;


-- ============================================================================
-- Challenge #28: Employees Earning More Than Their Department Average
-- Question: Return emp_id, emp_name, department, salary, and dept_avg_salary
--           (rounded to 2 decimal places) for employees earning strictly more
--           than their department's average salary.
-- ============================================================================

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

INSERT INTO Employees (emp_id, emp_name, department, salary)
VALUES
    -- IT department
    (1, 'Arjun', 'IT', 60000),
    (2, 'Rahul', 'IT', 45000),
    (3, 'Priya', 'IT', 75000),
    (4, 'Sneha', 'IT', 50000),
    -- HR department
    (5, 'Anil', 'HR', 40000),
    (6, 'Divya', 'HR', 55000),
    (7, 'Kiran', 'HR', 35000),
    -- Finance department
    (8, 'Meera', 'Finance', 70000),
    (9, 'Vikram', 'Finance', 50000),
    (10, 'Ravi', 'Finance', 60000),
    -- Sales department
    (11, 'Neha', 'Sales', 30000),
    (12, 'Amit', 'Sales', 45000),
    (13, 'Varun', 'Sales', 35000);

WITH DeptAvg AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        AVG(salary) OVER (PARTITION BY department) AS dept_avg_salary
    FROM Employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    CAST(dept_avg_salary AS DECIMAL(10, 2)) AS dept_avg_salary
FROM DeptAvg
WHERE salary > dept_avg_salary
ORDER BY emp_id, emp_name;


-- ============================================================================
-- Challenge #29: Detect Overlapping Bookings
-- Question: Find all pairs of different bookings for the same room_id whose
--           date ranges overlap (same-day check-out/check-in does not overlap).
-- ============================================================================

CREATE TABLE RoomBookings (
    booking_id INT PRIMARY KEY,
    room_id INT,
    check_in DATE,
    check_out DATE
);

INSERT INTO RoomBookings (booking_id, room_id, check_in, check_out)
VALUES
    -- Room 101: Multiple overlapping bookings
    (1, 101, '2025-01-01', '2025-01-05'),
    (2, 101, '2025-01-03', '2025-01-07'),
    (3, 101, '2025-01-05', '2025-01-10'),
    (4, 101, '2025-01-08', '2025-01-12'),
    -- Room 102: No overlapping bookings
    (5, 102, '2025-02-01', '2025-02-05'),
    (6, 102, '2025-02-05', '2025-02-10'),
    (7, 102, '2025-02-10', '2025-02-15'),
    -- Room 103: All bookings overlap
    (8, 103, '2025-03-01', '2025-03-10'),
    (9, 103, '2025-03-05', '2025-03-12'),
    (10, 103, '2025-03-08', '2025-03-15'),
    -- Room 104: Only one booking
    (11, 104, '2025-04-01', '2025-04-05'),
    -- Room 105: One booking inside another
    (12, 105, '2025-05-01', '2025-05-15'),
    (13, 105, '2025-05-05', '2025-05-08'),
    -- Different rooms, overlapping dates
    (14, 106, '2025-06-01', '2025-06-05'),
    (15, 107, '2025-06-02', '2025-06-06');

SELECT
    b1.room_id,
    b1.booking_id AS booking_1,
    b2.booking_id AS booking_2
FROM RoomBookings b1
INNER JOIN RoomBookings b2
    ON b2.room_id = b1.room_id
   AND b1.booking_id < b2.booking_id
WHERE b1.check_in < b2.check_out
  AND b1.check_out > b2.check_in
ORDER BY b1.room_id, booking_1;


-- ============================================================================
-- Challenge #30: Median Salary per Department
-- Question: Return each department and its median salary using PERCENTILE_CONT.
-- ============================================================================

CREATE TABLE Employees1 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

INSERT INTO Employees1 (emp_id, emp_name, department, salary)
VALUES
    -- IT: Odd number of employees (5)
    (1, 'Arjun', 'IT', 60000),
    (2, 'Rahul', 'IT', 45000),
    (3, 'Priya', 'IT', 75000),
    (4, 'Sneha', 'IT', 50000),
    (5, 'Kiran', 'IT', 80000),
    -- HR: Even number of employees (4)
    (6, 'Anil', 'HR', 40000),
    (7, 'Divya', 'HR', 55000),
    (8, 'Meera', 'HR', 35000),
    (9, 'Vikram', 'HR', 65000),
    -- Finance: Odd number of employees (3)
    (10, 'Ravi', 'Finance', 70000),
    (11, 'Neha', 'Finance', 50000),
    (12, 'Amit', 'Finance', 60000),
    -- Sales: Even number of employees (2)
    (13, 'Varun', 'Sales', 30000),
    (14, 'Sneha', 'Sales', 50000);

SELECT DISTINCT
    department,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary)
        OVER (PARTITION BY department) AS median_salary
FROM Employees1
ORDER BY department;