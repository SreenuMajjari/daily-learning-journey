-- ============================================================================
-- SQL Practice Challenges (Part 7: Challenges #31 - #35)
-- Dialect: SQL Server (T-SQL) — with MySQL note for Challenge #35
-- ============================================================================


-- ============================================================================
-- Challenge #31: Highest Salary in Each Department Without Using MAX()
-- Question: Find the highest salary in each department without using MAX().
-- ============================================================================

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

INSERT INTO Employees (emp_id, emp_name, department, salary)
VALUES
    -- IT
    (1, 'Arjun', 'IT', 60000),
    (2, 'Rahul', 'IT', 75000),
    (3, 'Priya', 'IT', 52000),
    -- HR
    (4, 'Anil', 'HR', 45000),
    (5, 'Divya', 'HR', 58000),
    (6, 'Kiran', 'HR', 41000),
    -- Finance
    (7, 'Meera', 'Finance', 70000),
    (8, 'Vikram', 'Finance', 82000),
    -- Sales
    (9, 'Neha', 'Sales', 48000),
    (10, 'Amit', 'Sales', 55000);

SELECT
    department,
    salary AS highest_salary
FROM (
    SELECT
        department,
        salary,
        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS rn
    FROM Employees
) AS t
WHERE rn = 1
ORDER BY department;


-- ============================================================================
-- Challenge #32: Customers Who Made Purchases in Every Month of a Year
-- Question: Find customers who purchased in all 12 distinct months of a year.
-- ============================================================================

CREATE TABLE Purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    customer_name VARCHAR(50),
    purchase_date DATE,
    amount DECIMAL(10, 2)
);

INSERT INTO Purchases (purchase_id, customer_id, customer_name, purchase_date, amount)
VALUES
    -- Customer 101 (Aarav): Purchased in ALL 12 months of 2025
    (1,  101, 'Aarav', '2025-01-10', 250.00),
    (2,  101, 'Aarav', '2025-02-14', 300.00),
    (3,  101, 'Aarav', '2025-03-08', 180.00),
    (4,  101, 'Aarav', '2025-04-22', 400.00),
    (5,  101, 'Aarav', '2025-05-19', 220.00),
    (6,  101, 'Aarav', '2025-06-05', 310.00),
    (7,  101, 'Aarav', '2025-07-11', 275.00),
    (8,  101, 'Aarav', '2025-08-29', 350.00),
    (9,  101, 'Aarav', '2025-09-17', 290.00),
    (10, 101, 'Aarav', '2025-10-03', 410.00),
    (11, 101, 'Aarav', '2025-11-25', 500.00),
    (12, 101, 'Aarav', '2025-12-30', 600.00),
    -- Extra purchase in Dec 2025 (tests COUNT(DISTINCT MONTH(...)))
    (13, 101, 'Aarav', '2025-12-31', 150.00),

    -- Customer 102 (Bhavna): Purchased in 11 months of 2025 (missing June)
    (14, 102, 'Bhavna', '2025-01-12', 200.00),
    (15, 102, 'Bhavna', '2025-02-18', 210.00),
    (16, 102, 'Bhavna', '2025-03-20', 190.00),
    (17, 102, 'Bhavna', '2025-04-09', 240.00),
    (18, 102, 'Bhavna', '2025-05-15', 300.00),
    (19, 102, 'Bhavna', '2025-07-04', 280.00),
    (20, 102, 'Bhavna', '2025-08-19', 260.00),
    (21, 102, 'Bhavna', '2025-09-22', 230.00),
    (22, 102, 'Bhavna', '2025-10-14', 320.00),
    (23, 102, 'Bhavna', '2025-11-08', 270.00),
    (24, 102, 'Bhavna', '2025-12-21', 350.00),

    -- Customer 103 (Chirag): Split across 2025 and 2026 (should NOT qualify)
    (25, 103, 'Chirag', '2025-11-05', 400.00),
    (26, 103, 'Chirag', '2025-12-10', 450.00),
    (27, 103, 'Chirag', '2026-01-15', 500.00);

SELECT
    customer_id,
    customer_name,
    YEAR(purchase_date) AS purchase_year,
    COUNT(DISTINCT MONTH(purchase_date)) AS active_months
FROM Purchases
GROUP BY customer_id, customer_name, YEAR(purchase_date)
HAVING COUNT(DISTINCT MONTH(purchase_date)) = 12
ORDER BY customer_id, purchase_year;


-- ============================================================================
-- Challenge #33: Percentage Contribution of Each Product to Total Sales
-- Question: Calculate each product's percentage share of overall revenue.
-- ============================================================================

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    revenue DECIMAL(12, 2)
);

INSERT INTO Products (product_id, product_name, revenue)
VALUES
    (1, 'Laptop',   50000.00),
    (2, 'Laptop',   25000.00),
    (3, 'Phone',    40000.00),
    (4, 'Tablet',   20000.00),
    (5, 'Monitor',  15000.00),
    (6, 'Keyboard', 10000.00);

SELECT
    product_name,
    SUM(revenue) AS product_revenue,
    CAST(
        SUM(revenue) * 100.0 / SUM(SUM(revenue)) OVER ()
        AS DECIMAL(10, 2)
    ) AS pct_of_total
FROM Products
GROUP BY product_name
ORDER BY pct_of_total DESC;


-- ============================================================================
-- Challenge #34: Second Purchase Date of Every Customer
-- Question: Return each customer's second purchase date (reuses Purchases).
-- ============================================================================

SELECT
    customer_id,
    customer_name,
    purchase_date AS second_purchase_date
FROM (
    SELECT
        customer_id,
        customer_name,
        purchase_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id, customer_name
            ORDER BY purchase_date ASC, purchase_id ASC
        ) AS purchase_row
    FROM Purchases
) AS t
WHERE purchase_row = 2
ORDER BY customer_id;


-- ============================================================================
-- Challenge #35: Inactive Customers (No Orders in the Last 90 Days)
-- Question: Find customers who haven't ordered in the last 90 days, including
--           customers who have never placed an order.
-- ============================================================================

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers (customer_id, customer_name)
VALUES
    (1, 'Aarav'),
    (2, 'Bhavna'),
    (3, 'Chirag'),
    (4, 'Divya'),
    (5, 'Eshan');

INSERT INTO Orders (order_id, customer_id, order_date, amount)
VALUES
    -- Active: ordered within the last 90 days
    (1, 1, '2026-12-20', 1200.00),
    (2, 2, '2026-11-15',  850.00),
    -- Inactive: last order was more than 90 days before 2027-01-01
    (3, 3, '2026-08-10',  950.00),
    (4, 4, '2026-05-01', 1500.00);
    -- Customer 5 (Eshan): Never placed an order (should appear as inactive)

-- SQL Server (T-SQL)
SELECT
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF(DAY, MAX(o.order_date), CAST(GETDATE() AS DATE)) AS days_since_last_order
FROM Customers c
LEFT JOIN Orders o
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING DATEDIFF(DAY, MAX(o.order_date), CAST(GETDATE() AS DATE)) > 90
    OR MAX(o.order_date) IS NULL
ORDER BY c.customer_id;

/*
-- MySQL equivalent
SELECT
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF(CURDATE(), MAX(o.order_date)) AS days_since_last_order
FROM Customers c
LEFT JOIN Orders o
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING DATEDIFF(CURDATE(), MAX(o.order_date)) > 90
    OR MAX(o.order_date) IS NULL
ORDER BY c.customer_id;
*/