-- ============================================================
-- SQL 101 | Grade 9: Extras — Engine-Specific Topics
-- ============================================================
-- This grade covers technology-specific features.
-- Work through the section that matches your chosen database engine.
-- ============================================================


-- ============================================================
-- SECTION A: SQL Server / T-SQL — Cursors and Variables
-- ============================================================

-- Exercise 9A.1
-- Declare a variable called @avg_salary and set it to the
-- average salary from the employees table. Then SELECT it.

-- YOUR QUERY HERE:


-- Exercise 9A.2
-- Write a T-SQL cursor that loops through all employees in the
-- Engineering department and prints their firstname and salary.
-- Tip: Use PRINT inside the cursor loop.

-- YOUR QUERY HERE:


-- Exercise 9A.3 (Challenge)
-- Write a stored procedure called usp_GetEmployeesByDept
-- that accepts a @departmentname parameter and returns all
-- employees in that department.

-- YOUR QUERY HERE:


-- ============================================================
-- SECTION B: DuckDB — Reading CSV Files
-- ============================================================

-- Exercise 9B.1
-- DuckDB can read CSV files directly using read_csv_auto().
-- Create a sample CSV string as a reference and practice
-- querying it using DuckDB's CSV reader.
-- Example:
--   SELECT * FROM read_csv_auto('path/to/file.csv');
-- Write a query to read a CSV file of your choice.

-- YOUR QUERY HERE:


-- Exercise 9B.2
-- Use DuckDB's read_csv_auto with explicit column typing.
-- Specify at least one column name and its type.

-- YOUR QUERY HERE:


-- ============================================================
-- SECTION C: PostgreSQL — Window Functions Extras
-- ============================================================

-- Exercise 9C.1
-- Use LAG() to show each employee's salary alongside
-- the salary of the employee hired just before them
-- (ordered by hiredate). Alias the previous salary as prev_salary.

-- YOUR QUERY HERE:


-- Exercise 9C.2
-- Use LEAD() to show each order's value and the value of
-- the next order (ordered by orderdate).

-- YOUR QUERY HERE:


-- ============================================================
-- SECTION D: Open-Ended Capstone
-- ============================================================
-- These exercises work with any engine.

-- Exercise 9D.1
-- Write a query that you think represents the most complex thing
-- you have learned. It should use at least 3 different concepts
-- from across the course grades.
-- Add a comment above it explaining what it does.

-- DESCRIPTION:

-- YOUR QUERY HERE:


-- Exercise 9D.2
-- Can you find an inefficiency in one of your earlier exercise queries?
-- Paste the original below, then write an improved version.

-- ORIGINAL:

-- IMPROVED:

-- EXPLANATION OF IMPROVEMENT:
