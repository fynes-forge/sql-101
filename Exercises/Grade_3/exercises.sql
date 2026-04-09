-- ============================================================
-- SQL 101 | Grade 3: Advanced Data Retrieval
-- ============================================================
-- Prerequisites: Complete Grades 1 & 2 before starting here.
-- Tip: See Resources/tips.md for JOIN types reference.
-- ============================================================


-- ------------------------------------------------------------
-- Lesson 1: Joins
-- ------------------------------------------------------------

-- Exercise 3.1
-- Select all columns from orders and orderdetails using an INNER JOIN.
-- Only return rows with matching values in both tables.

-- YOUR QUERY HERE:


-- Exercise 3.2
-- Join employees and departments.
-- Return only employees who work in the HR department.
-- Show: firstname, lastname, salary.

-- YOUR QUERY HERE:


-- Exercise 3.3
-- Find product categories that do NOT have any products.
-- Tip: Use a LEFT JOIN between categories and products,
--      then filter where the product side is NULL.

-- YOUR QUERY HERE:


-- Exercise 3.4
-- Show each customer's full name and all of their orders.
-- Include customers who have never placed an order.
-- Show: firstname, lastname, orderid, orderdate.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 2: Aggregation — GROUP BY and HAVING
-- ------------------------------------------------------------

-- Exercise 3.5
-- List all employee firstnames and count how many employees share each name.
-- Order from most common to least.

-- YOUR QUERY HERE:


-- Exercise 3.6
-- For each order, calculate the total order value (sum of quantity * unitprice).
-- Only return orders with a total value greater than 500.

-- YOUR QUERY HERE:


-- Exercise 3.7
-- Show the number of employees in each department.
-- Only include departments with more than 2 employees.
-- Show: departmentname, employee_count.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 3: Subqueries
-- ------------------------------------------------------------

-- Exercise 3.8
-- Get all employees where their department is HR or IT.
-- Use a subquery (not IN with literal values).

-- YOUR QUERY HERE:


-- Exercise 3.9
-- Find all employees who earn more than the average salary.
-- Show: firstname, lastname, salary.

-- YOUR QUERY HERE:


-- Exercise 3.10 (Challenge)
-- For each employee, show their salary and how it compares to
-- the average salary in their department.
-- Show: firstname, lastname, salary, dept_avg_salary.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 4: Set Operations
-- ------------------------------------------------------------

-- Exercise 3.11
-- Get a combined list of all firstnames from both employees and customers
-- with no duplicates. Sort alphabetically.

-- YOUR QUERY HERE:


-- Exercise 3.12
-- Find firstnames that appear in BOTH the employees and customers tables.

-- YOUR QUERY HERE:
