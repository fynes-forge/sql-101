# SQL 101 — Quick Reference & Tips

A handy cheat sheet to keep open while working through the exercises.

---

## Query Structure — Always in This Order

```sql
SELECT   columns          -- what to return
FROM     table            -- source table
JOIN     other ON ...     -- link other tables (optional)
WHERE    condition        -- filter rows BEFORE grouping
GROUP BY columns          -- group rows
HAVING   condition        -- filter groups AFTER grouping
ORDER BY columns          -- sort the result
LIMIT    n;               -- restrict number of rows
```

> **Tip:** Even though you write `SELECT` first, the database evaluates `FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT`. Knowing this order explains why you can't use a `SELECT` alias in a `WHERE` clause.

---

## Grade 1 — Filtering Cheat Sheet

| Operator | Meaning | Example |
|----------|---------|---------|
| `=`  | Equal | `salary = 50000` |
| `<>` or `!=` | Not equal | `status <> 'cancelled'` |
| `>`  | Greater than | `salary > 60000` |
| `<`  | Less than | `price < 20` |
| `>=` | Greater or equal | `yearsofexperience >= 5` |
| `<=` | Less or equal | `price <= 100` |
| `AND` | Both conditions true | `dept = 2 AND salary > 70000` |
| `OR` | Either condition true | `dept = 1 OR dept = 2` |
| `NOT` | Negate condition | `NOT status = 'cancelled'` |
| `IS NULL` | No value | `contractenddate IS NULL` |
| `IS NOT NULL` | Has a value | `contractenddate IS NOT NULL` |
| `BETWEEN x AND y` | Inclusive range | `salary BETWEEN 50000 AND 80000` |
| `IN (...)` | Matches list | `departmentid IN (1, 2, 3)` |
| `LIKE 'A%'` | Pattern match | `firstname LIKE 'A%'` |

---

## Grade 2 — Aggregate Functions

| Function | What it does |
|----------|-------------|
| `COUNT(*)` | Counts all rows |
| `COUNT(col)` | Counts non-NULL values |
| `SUM(col)` | Adds up numeric values |
| `AVG(col)` | Calculates the mean |
| `MIN(col)` | Smallest value |
| `MAX(col)` | Largest value |

> **Tip:** `COUNT(*)` counts every row. `COUNT(contractenddate)` only counts rows where `contractenddate` is not NULL — useful for counting active/inactive employees.

---

## Grade 3 — JOIN Types

```
employees          departments
─────────          ───────────
  e1  → dept 1  ←  dept 1
  e2  → dept 2  ←  dept 2
  e3  → NULL       dept 3 (no employees)
```

| Join Type | Returns |
|-----------|---------|
| `INNER JOIN` | Only rows with matches in **both** tables |
| `LEFT JOIN` | All rows from left table + matches from right (NULLs where no match) |
| `RIGHT JOIN` | All rows from right table + matches from left |
| `FULL OUTER JOIN` | All rows from both tables (NULLs where no match) |

> **Tip:** When in doubt, start with a `LEFT JOIN`. It never loses rows from your primary table, so it's easier to debug.

---

## Grade 4 — Data Modification Safety Tips

> ⚠️ Always run a `SELECT` with the same `WHERE` clause before executing `UPDATE` or `DELETE`. Verify the rows look right first!

```sql
-- Step 1: Check what you're about to change
SELECT * FROM employees WHERE departmentid = 5;

-- Step 2: Then update
UPDATE employees SET salary = salary * 1.05 WHERE departmentid = 5;
```

---

## Grade 5 — Data Types Quick Reference

| Type | Use for |
|------|---------|
| `INT` / `INTEGER` | Whole numbers, IDs |
| `DECIMAL(p, s)` | Exact decimals (e.g. money). `p` = total digits, `s` = decimal places |
| `VARCHAR(n)` | Variable-length text up to n characters |
| `CHAR(n)` | Fixed-length text (padded with spaces) |
| `DATE` | Date only (YYYY-MM-DD) |
| `TIMESTAMP` / `DATETIME` | Date + time |
| `BOOLEAN` / `BIT` | True/false |

---

## Grade 6 — Useful Functions

### Strings
```sql
UPPER('hello')          -- 'HELLO'
LOWER('HELLO')          -- 'hello'
LENGTH('hello')         -- 5
TRIM('  hi  ')          -- 'hi'
CONCAT('a', 'b')        -- 'ab'   (or use ||  in DuckDB/Postgres)
SUBSTRING('hello', 1, 3) -- 'hel'
```

### Dates
```sql
CURRENT_DATE            -- today's date
CURRENT_TIMESTAMP       -- now
```

### Maths
```sql
ROUND(3.14159, 2)       -- 3.14
ABS(-10)                -- 10
CEIL(4.1)               -- 5
FLOOR(4.9)              -- 4
```

### CASE
```sql
SELECT firstname,
       CASE
           WHEN salary > 80000 THEN 'Senior'
           WHEN salary > 60000 THEN 'Mid'
           ELSE 'Junior'
       END AS level
FROM employees;
```

---

## Grade 7 — CTE Syntax

```sql
WITH department_totals AS (
    SELECT departmentid, SUM(salary) AS total_salary
    FROM employees
    GROUP BY departmentid
)
SELECT d.departmentname, dt.total_salary
FROM departments d
JOIN department_totals dt ON d.departmentid = dt.departmentid
ORDER BY dt.total_salary DESC;
```

> **Tip:** CTEs make complex queries readable. Give them clear names — treat them like temporary named views.

---

## Grade 8 — Transaction Pattern

```sql
BEGIN TRANSACTION;

    -- your changes here
    UPDATE employees SET salary = salary + 5000 WHERE employeeid = 1;

    -- if something goes wrong:
    -- ROLLBACK;

COMMIT;
```

---

## General Debugging Tips

1. **Start simple.** `SELECT * FROM table LIMIT 10;` — understand the data before querying it.
2. **Build up gradually.** Add one clause at a time.
3. **Check for NULLs.** Many unexpected results come from NULL comparisons. `NULL = NULL` is `FALSE` — use `IS NULL`.
4. **Name your columns.** Use aliases (`AS`) for calculated columns so results are readable.
5. **Indent your SQL.** Well-formatted queries are easier to debug.
