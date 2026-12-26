-- ============================================================================
-- SQL Practice Challenges & Solutions
-- ============================================================================

-- 1. Second-Highest Distinct Salary per Department
-- Question: Write a SQL query to find the second-highest distinct salary in
-- each department from the Employees table (emp_id, emp_name, department, salary).
SELECT e.department, MAX(e.salary) AS second_highest_salary
FROM Employees e
WHERE e.salary < (
    SELECT MAX(e1.salary)
    FROM Employees e1
    WHERE e.department = e1.department
)
GROUP BY e.department;

-- Alternative (using DENSE_RANK - scales easily to Nth highest):
WITH RankedSalaries AS (
    SELECT
        department,
        salary,
        DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk
    FROM Employees
)
SELECT DISTINCT department, salary AS second_highest_salary
FROM RankedSalaries
WHERE rnk = 2;


-- 2. High-Value Repeat Customers
-- Question: Write a SQL query to find all customer_ids from the Orders table
-- (order_id, customer_id, order_date, amount) who have spent more than 500
-- in total AND placed at least 2 orders.
SELECT customer_id, SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(amount) > 500 AND COUNT(*) >= 2
ORDER BY customer_id;


-- 3. Customers With No Orders
-- Question: Write a SQL query to find all customer_names from Customers
-- (customer_id, customer_name) who have never placed an order in Orders
-- (order_id, customer_id, amount).
SELECT c.customer_name
FROM Customers c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
WHERE o.customer_id IS NULL;


-- 4. Running Total per Employee
-- Question: Write a SQL query to calculate the running total (cumulative sum)
-- of amount for each employee (emp_id), ordered by sale_date, from the Sales
-- table (sale_id, emp_id, sale_date, amount).
SELECT
    emp_id,
    sale_date,
    amount,
    SUM(amount) OVER (PARTITION BY emp_id ORDER BY sale_date, sale_id) AS running_total
FROM Sales;


-- 5. Employees Earning More Than Their Manager
-- Question: Write a SQL query to find all employees (emp_name, salary) from
-- the Employees table (emp_id, emp_name, manager_id, salary) who earn more
-- than their direct manager.
SELECT e.emp_name, e.salary
FROM Employees e
JOIN Employees m ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;