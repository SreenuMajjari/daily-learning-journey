# SQL JOURNEY | DAY 02

**Grouping · Aggregation · Conditional Logic · Subqueries**

Strengthening SQL skills through intermediate and hard-level problem solving.

## Overview

Day 02 focuses on grouping records, performing aggregate calculations, applying conditional logic, and comparing results using subqueries in Microsoft SQL Server.

| Metric | Details |
|---|---|
| Practice sets | 2 |
| Total records | 54 |
| SQL challenges | 10 |
| Database | Microsoft SQL Server |
| Language | T-SQL |

## Repository Structure

```text
Day-02/
│
├── README.md
├── 01-Employees.sql
└── 02-Bank-Transactions.sql
```

Each SQL file contains its own table creation, sample records, and practice queries.

---

## 01 — Employee Analysis

**Dataset:** employees · 26 records

**Focus:** Grouping, filtering, and aggregate calculations.

| No. | Challenge | SQL Concepts |
|---|---|---|
| 01 | Count employees working in each city | COUNT, GROUP BY |
| 02 | Calculate department-wise average salary for employees who joined in 2019 or later | WHERE, AVG, ROUND, GROUP BY, ORDER BY |
| 03 | Find departments with at least 5 employees | COUNT, GROUP BY, HAVING |
| 04 | Count different job roles in each department | COUNT, DISTINCT, GROUP BY |
| 05 | Calculate total salary for each city and department combination, showing totals above 100000 | SUM, GROUP BY, HAVING, ORDER BY |

**Key takeaway:** Using aggregate functions and grouping to analyze employee distribution, salary patterns, and department-level information.

---

## 02 — Bank Transaction Analysis

**Dataset:** bank_txns · 28 records

**Focus:** Conditional aggregation and advanced SQL queries.

| No. | Challenge | SQL Concepts |
|---|---|---|
| 01 | Calculate successful deposits, withdrawals, and net balance for each branch | CASE WHEN, SUM, GROUP BY, HAVING |
| 02 | Find accounts with at least 3 successful transactions and total deposits above 30000 | COUNT, SUM, CASE WHEN, HAVING |
| 03 | Calculate monthly transaction counts, failed transactions, and failure percentages | MONTH, COUNT, CASE WHEN, ROUND |
| 04 | Find branches whose average successful transaction amount is higher than the bank-wide average | AVG, GROUP BY, HAVING, Subquery |
| 05 | Find accounts where the largest successful withdrawal is at least 40% of the largest successful deposit | MAX, CASE WHEN, HAVING |

**Key takeaway:** Applying conditional logic inside aggregate functions to solve financial analysis problems and comparing grouped results against overall results.

---

## Concepts Practiced

| Category | SQL Concepts |
|---|---|
| Grouping | GROUP BY |
| Filtering Groups | HAVING |
| Counting | COUNT, COUNT(DISTINCT) |
| Aggregation | SUM, AVG, MAX |
| Conditional Logic | CASE WHEN |
| Conditional Aggregation | SUM(CASE WHEN), MAX(CASE WHEN) |
| Date Functions | MONTH |
| Subqueries | Nested SELECT |
| Numerical Formatting | ROUND |
| Sorting | ORDER BY, DESC |

---

## Important Learnings

### 01. WHERE vs HAVING

- WHERE filters individual records before grouping.
- HAVING filters groups after aggregation.

### 02. Conditional Aggregation

Use CASE WHEN inside aggregate functions to calculate values based on specific conditions.

Example:

```sql
SUM(CASE
    WHEN txn_type = 'Deposit'
    THEN amount
    ELSE 0
END)
```

### 03. COUNT() with CASE WHEN

- `COUNT(CASE WHEN condition THEN 1 END)` counts only matching records.
- `COUNT(CASE WHEN condition THEN 1 ELSE 0 END)` counts all rows because both 1 and 0 are non-NULL.

### 04. Subqueries

A subquery allows one query to use the result of another query.

Example:

```sql
HAVING AVG(amount) >
(
    SELECT AVG(amount)
    FROM bank_txns
    WHERE status = 'Success'
);
```

### 05. Aggregate Functions

- COUNT() — Number of records
- SUM() — Total value
- AVG() — Average value
- MAX() — Highest value
- MIN() — Lowest value

### 06. Percentage Calculation

Failure percentage can be calculated using:

```text
(Failed Transactions / Total Transactions) * 100
```

Use decimal arithmetic when calculating percentages to avoid integer division.

---

## Day 02 — Progress

- [x] Employee grouping and aggregation
- [x] Department-wise salary analysis
- [x] Conditional aggregation
- [x] Account-level transaction analysis
- [x] Monthly failure percentage
- [x] Subquery-based comparisons
- [x] Hard-level SQL practice

**Environment:** Microsoft SQL Server 2025 Express · T-SQL · VS Code

Learn consistently. Query confidently. Improve every day.

**Next: Day 03 — More SQL problem solving.**