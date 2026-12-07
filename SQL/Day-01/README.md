# SQL JOURNEY | DAY 01

### Filtering · Sorting · Aggregation

> Building strong SQL fundamentals through hands-on problem solving.

---

## Overview

The first day focuses on retrieving, filtering, sorting, and summarizing data using Microsoft SQL Server.

| Metric | Details |
|:--|:--|
| Practice sets | 3 |
| Total records | 78 |
| SQL challenges | 15 |
| Database | Microsoft SQL Server |
| Language | T-SQL |

---

## Repository Structure

```text
Day-01/
│
├── README.md
├── 01-Products.sql
├── 02-Flights.sql
└── 03-Student-Marks.sql
```

Each SQL file contains its own table creation, sample records, and practice queries.

---

## 01 — Product Analysis

**Dataset:** `products` · 26 records

**Focus:** Data retrieval and filtering.

| No. | Challenge | SQL Concepts |
|:--:|:--|:--|
| 01 | Electronics products below ₹3,000 | `WHERE`, `AND`, `ORDER BY` |
| 02 | Find all unique brands | `DISTINCT` |
| 03 | Products with stock below 20 | `WHERE`, `ORDER BY` |
| 04 | Products containing Shoes or Shirt within a price range | `LIKE`, `OR`, `BETWEEN` |
| 05 | Three most expensive in-stock products from selected categories | `IN`, `TOP`, `ORDER BY` |

**Key takeaway:** Combining multiple conditions to retrieve specific records from a dataset.

---

## 02 — Flight Analysis

**Dataset:** `flights` · 26 records

**Focus:** Advanced filtering conditions.

| No. | Challenge | SQL Concepts |
|:--:|:--|:--|
| 01 | Flights to destinations starting with M or P | `LIKE`, `OR` |
| 02 | Non-cancelled flights with recorded remarks | `IS NOT NULL`, `<>` |
| 03 | Flights from selected cities within a date range | `BETWEEN`, `IN` |
| 04 | Unique airlines operating flights longer than 150 minutes | `DISTINCT` |
| 05 | Three most expensive flights that were not delayed | `TOP`, `<>`, `ORDER BY` |

**Key takeaway:** Working with text patterns, missing values, dates, and multiple filtering conditions.

---

## 03 — Student Performance Analysis

**Dataset:** `student_marks` · 26 records

**Focus:** Aggregate functions and grouped analysis.

| No. | Challenge | SQL Concepts |
|:--:|:--|:--|
| 01 | Count mark records per department | `COUNT`, `GROUP BY` |
| 02 | Calculate average marks for each subject | `AVG`, `GROUP BY`, `ORDER BY` |
| 03 | Find departments with average marks above 70 | `AVG`, `HAVING` |
| 04 | Find students with total marks above 250 | `SUM`, `HAVING` |
| 05 | Find minimum and maximum marks per department and semester | `MIN`, `MAX`, `GROUP BY` |

**Key takeaway:** Turning individual records into meaningful summaries using aggregate functions.

---

## Concepts Mastered

| Category | SQL Concepts |
|:--|:--|
| Retrieval | `SELECT`, `DISTINCT` |
| Filtering | `WHERE`, `AND`, `OR`, `IN` |
| Pattern Matching | `LIKE`, `%` |
| Range Filtering | `BETWEEN` |
| Sorting | `ORDER BY`, `ASC`, `DESC` |
| Result Limiting | `TOP` |
| NULL Handling | `IS NULL`, `IS NOT NULL` |
| Aggregation | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` |
| Grouping | `GROUP BY`, `HAVING` |

---

## Important Learnings

**01. WHERE vs HAVING**

- `WHERE` filters individual rows before grouping.
- `HAVING` filters groups after aggregation.

**02. NULL Handling**

Use `IS NULL` and `IS NOT NULL` instead of comparing NULL with `=`.

**03. Logical Operators**

`AND` takes precedence over `OR`. Parentheses help control the intended filtering logic.

**04. Aggregate Functions**

- `COUNT()` — Number of records
- `SUM()` — Total value
- `AVG()` — Average value
- `MIN()` — Lowest value
- `MAX()` — Highest value

**05. SQL Server Specifics**

- Use `TOP` to limit returned rows.
- `AVG()` on an integer expression returns an integer. Use `AVG(marks * 1.0)` to calculate a decimal average.

---

## Day 01 — Progress

- [x] Product filtering
- [x] Flight filtering
- [x] Aggregate functions
- [x] GROUP BY and HAVING
- [x] SQL Server syntax practice

<sub>Environment: Microsoft SQL Server · T-SQL · VS Code</sub>

---

*Learn consistently. Query confidently. Improve every day.*

**Next:** Day 02 — More SQL problem solving.