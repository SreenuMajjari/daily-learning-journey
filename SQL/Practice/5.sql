-- ============================================================================
-- SQL Practice Challenges (Part 5: Challenges #21 - #25)
-- Dialect: SQL Server (T-SQL)
-- ============================================================================


-- ============================================================================
-- Challenge #21: Percentage of Total Revenue per Category
-- Question: Show each category, its total revenue, and its percentage share
--           of overall company revenue rounded to 2 decimal places.
-- ============================================================================

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    category VARCHAR(50),
    amount DECIMAL(10, 2)
);

INSERT INTO Sales (sale_id, category, amount)
VALUES
    (1, 'Electronics', 5000),
    (2, 'Clothing', 2000),
    (3, 'Electronics', 3000),
    (4, 'Furniture', 4000),
    (5, 'Clothing', 1500),
    (6, 'Electronics', 2000),
    (7, 'Furniture', 2500),
    (8, 'Food', 1000),
    (9, 'Clothing', 2500),
    (10, 'Food', 1500),
    (11, 'Furniture', 1500),
    (12, 'Electronics', 1000);

SELECT
    category,
    category_revenue,
    CAST(
        category_revenue * 100.0 / SUM(category_revenue) OVER ()
        AS DECIMAL(10, 2)
    ) AS pct_of_total
FROM (
    SELECT
        category,
        SUM(amount) AS category_revenue
    FROM Sales
    GROUP BY category
) AS t
ORDER BY pct_of_total DESC;


-- ============================================================================
-- Challenge #22: Inactive Customers (Date-Filtered Anti-Join)
-- Question: Find all customers who placed zero orders in 2026 (including
--           customers who have never ordered or only ordered before 2026).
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
    (101, 'Aarav'),
    (102, 'Bhavna'),
    (103, 'Chirag'),
    (104, 'Divya'),
    (105, 'Eshan'),
    (106, 'Farah'),
    (107, 'Gaurav'),
    (108, 'Harini'),
    (109, 'Ishaan'),
    (110, 'Jaya');

INSERT INTO Orders (order_id, customer_id, order_date, amount)
VALUES
    -- Customer 101: Orders only in 2025
    (1, 101, '2025-02-10', 1500.00),
    (2, 101, '2025-08-15', 2500.00),
    -- Customer 102: Orders in 2026
    (3, 102, '2026-01-05', 3000.00),
    (4, 102, '2026-03-12', 4500.00),
    -- Customer 103: Never placed an order
    -- Customer 104: Orders only in 2025
    (5, 104, '2025-05-20', 1200.00),
    -- Customer 105: Orders in both 2025 and 2026
    (6, 105, '2025-11-10', 2000.00),
    (7, 105, '2026-02-14', 3500.00),
    -- Customer 106: Orders only in 2026
    (8, 106, '2026-04-01', 1800.00),
    -- Customer 107: Never placed an order
    -- Customer 108: Orders only in 2024
    (9, 108, '2024-06-15', 5000.00),
    -- Customer 109: Orders in 2025 and 2026
    (10, 109, '2025-09-10', 2200.00),
    (11, 109, '2026-07-20', 4000.00),
    -- Customer 110: Orders only in 2025
    (12, 110, '2025-12-25', 1700.00);

SELECT
    c.customer_id,
    c.customer_name
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.customer_id = c.customer_id
      AND o.order_date >= '2026-01-01'
      AND o.order_date <  '2027-01-01'
)
ORDER BY c.customer_id;


-- ============================================================================
-- Challenge #23: First Time a Customer Spent Over $1,000
-- Question: For each customer_id, find the earliest order where cumulative
--           spend reached or exceeded 1000.
-- ============================================================================

DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10, 2)
);

INSERT INTO Orders (order_id, customer_id, order_date, amount)
VALUES
    -- Customer 101: Crosses 1000 on 3rd order
    (1, 101, '2025-01-01', 300.00),
    (2, 101, '2025-01-05', 400.00),
    (3, 101, '2025-01-10', 500.00),
    (4, 101, '2025-01-15', 200.00),
    -- Customer 102: Crosses 1000 on 2nd order
    (5, 102, '2025-02-01', 600.00),
    (6, 102, '2025-02-05', 700.00),
    (7, 102, '2025-02-10', 300.00),
    -- Customer 103: Never reaches 1000
    (8, 103, '2025-03-01', 200.00),
    (9, 103, '2025-03-05', 250.00),
    (10, 103, '2025-03-10', 300.00),
    -- Customer 104: Reaches exactly 1000
    (11, 104, '2025-04-01', 500.00),
    (12, 104, '2025-04-05', 500.00),
    (13, 104, '2025-04-10', 400.00),
    -- Customer 105: Crosses 1000 on 4th order
    (14, 105, '2025-05-01', 150.00),
    (15, 105, '2025-05-03', 250.00),
    (16, 105, '2025-05-06', 300.00),
    (17, 105, '2025-05-10', 400.00),
    -- Customer 106: Crosses 1000 on first order
    (18, 106, '2025-06-01', 1200.00),
    (19, 106, '2025-06-05', 300.00),
    -- Customer 107: Never reaches 1000
    (20, 107, '2025-07-01', 450.00),
    (21, 107, '2025-07-05', 350.00);

WITH running_total AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        SUM(amount) OVER (
            PARTITION BY customer_id
            ORDER BY order_date ASC, order_id ASC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS running_total
    FROM Orders
),
row_function AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        running_total,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date ASC, order_id ASC
        ) AS rnk
    FROM running_total
    WHERE running_total >= 1000
)
SELECT
    customer_id,
    order_id,
    order_date,
    running_total
FROM row_function
WHERE rnk = 1
ORDER BY customer_id;


-- ============================================================================
-- Challenge #24: Detect Price Changes (Only Show Changed Rows)
-- Question: Return only the rows where a product's price changed compared to
--           the previous recorded date (including each product's first row).
-- ============================================================================

CREATE TABLE ProductPrices (
    product_id INT,
    price_date DATE,
    price DECIMAL(10, 2),
    PRIMARY KEY (product_id, price_date)
);

INSERT INTO ProductPrices (product_id, price_date, price)
VALUES
    -- Product 101: Price changes multiple times
    (101, '2025-01-01', 100.00),
    (101, '2025-01-02', 100.00),
    (101, '2025-01-03', 120.00),
    (101, '2025-01-04', 120.00),
    (101, '2025-01-05', 150.00),
    (101, '2025-01-06', 150.00),
    -- Product 102: Price never changes
    (102, '2025-01-01', 250.00),
    (102, '2025-01-02', 250.00),
    (102, '2025-01-03', 250.00),
    (102, '2025-01-04', 250.00),
    -- Product 103: Price changes every day
    (103, '2025-02-01', 50.00),
    (103, '2025-02-02', 60.00),
    (103, '2025-02-03', 70.00),
    (103, '2025-02-04', 80.00),
    -- Product 104: Price decreases
    (104, '2025-03-01', 500.00),
    (104, '2025-03-02', 450.00),
    (104, '2025-03-03', 450.00),
    (104, '2025-03-04', 400.00),
    -- Product 105: Only one price record
    (105, '2025-04-01', 999.00);

WITH prev_pr AS (
    SELECT
        product_id,
        price_date,
        price,
        LAG(price, 1) OVER (
            PARTITION BY product_id
            ORDER BY price_date
        ) AS prev_price
    FROM ProductPrices
)
SELECT
    product_id,
    price_date,
    prev_price,
    price
FROM prev_pr
WHERE prev_price IS NULL
   OR price <> prev_price
ORDER BY product_id, price_date;


-- ============================================================================
-- Challenge #25: Combine Values into a Comma-Separated List
-- Question: Return one row per department with all employee names combined
--           into an alphabetically ordered comma-separated string.
-- ============================================================================

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);

INSERT INTO Employees (emp_id, emp_name, department)
VALUES
    (1, 'Rahul', 'IT'),
    (2, 'Anil', 'HR'),
    (3, 'Divya', 'IT'),
    (4, 'Arjun', 'IT'),
    (5, 'Sneha', 'HR'),
    (6, 'Kiran', 'Finance'),
    (7, 'Meera', 'Finance'),
    (8, 'Vikram', 'HR'),
    (9, 'Priya', 'IT'),
    (10, 'Amit', 'Finance'),
    (11, 'Ravi', 'Sales'),
    (12, 'Neha', 'Sales');

SELECT
    department,
    STRING_AGG(emp_name, ', ')
        WITHIN GROUP (ORDER BY emp_name) AS employee_names
FROM Employees
GROUP BY department
ORDER BY department;