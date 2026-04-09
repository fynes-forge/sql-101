-- ============================================================
-- SQL 101 | Grade 7: Performance Tuning and Optimization
-- ============================================================
-- Prerequisites: Complete Grades 1-6 before starting here.
-- ============================================================


-- ------------------------------------------------------------
-- Lesson 1: Indexes
-- ------------------------------------------------------------

-- Exercise 7.1
-- Create an index on the employees table for the departmentid column.
-- This will speed up queries that filter or join on departmentid.

-- YOUR QUERY HERE:


-- Exercise 7.2
-- Create an index on the orders table for the customerid column.

-- YOUR QUERY HERE:


-- Exercise 7.3
-- Create a composite index on orderdetails for (orderid, productid).
-- Think about why a composite index on a junction table is useful.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 2: Query Optimization
-- ------------------------------------------------------------

-- Exercise 7.4
-- The query below works but is not efficient. Rewrite it to avoid
-- selecting unnecessary columns and to filter early.
--
-- Original (inefficient):
--   SELECT * FROM employees e
--   JOIN departments d ON e.departmentid = d.departmentid
--   WHERE d.departmentname = 'Engineering';
--
-- Rewrite it to only return: firstname, lastname, salary

-- YOUR REWRITE HERE:


-- Exercise 7.5
-- Instead of using a subquery that runs for every row (correlated subquery),
-- rewrite this using a JOIN or CTE for better performance.
--
-- Original:
--   SELECT firstname, lastname,
--     (SELECT departmentname FROM departments WHERE departmentid = e.departmentid) AS dept
--   FROM employees e;

-- YOUR REWRITE HERE:


-- ------------------------------------------------------------
-- Lesson 3: Execution Plans
-- ------------------------------------------------------------

-- Exercise 7.6
-- Use EXPLAIN (or EXPLAIN PLAN in SQL Server) to view the execution plan
-- for a query that joins employees and departments.
-- Write down in a comment what type of join/scan the engine chose.

-- YOUR QUERY HERE:

-- NOTES ON THE EXECUTION PLAN:
-- (write your observations here as a comment)


-- ------------------------------------------------------------
-- Lesson 4: CTEs and Temporary Tables
-- ------------------------------------------------------------

-- Exercise 7.7
-- Write a CTE called high_earners that contains all employees
-- earning more than 70000. Then query the CTE to show their
-- department names alongside their names and salaries.

-- YOUR QUERY HERE:


-- Exercise 7.8
-- Write a CTE to calculate the total spent per customer
-- (from orders + orderdetails). Then join the result to the
-- customers table and show the top 5 spending customers.

-- YOUR QUERY HERE:


-- Exercise 7.9 (Challenge)
-- Use a recursive CTE to generate a series of numbers from 1 to 10.
-- Tip: This is engine-specific — check your engine's recursive CTE syntax.

-- YOUR QUERY HERE:


-- Exercise 7.10 (Challenge)
-- Create a temporary table called temp_dept_summary containing:
--   - departmentname
--   - employee_count
--   - avg_salary
-- Populate it, then SELECT from it to verify.

-- YOUR QUERY HERE:
