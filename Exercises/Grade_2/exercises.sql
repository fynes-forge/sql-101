-- ============================================================
-- SQL 101 | Grade 2: Intermediate Data Retrieval
-- ============================================================
-- Prerequisites: Complete Grade 1 before starting here.
-- Tip: See Resources/tips.md for aggregate function reference.
-- ============================================================


-- ------------------------------------------------------------
-- Lesson 1: Sorting Data — ORDER BY
-- ------------------------------------------------------------

-- Exercise 2.1
-- Select all employees ordered by firstname in DESCENDING order.

-- YOUR QUERY HERE:


-- Exercise 2.2
-- Select address, city, and postcode from the address table,
-- ordered by address DESCENDING and postcode ASCENDING.

-- YOUR QUERY HERE:


-- Exercise 2.3
-- Select all products ordered by price from most to least expensive.
-- Include productname, categoryid, and price.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 2: Limiting Results — LIMIT / TOP
-- ------------------------------------------------------------

-- Exercise 2.4
-- Select the top 5 highest-paid employees (show firstname, lastname, salary).

-- YOUR QUERY HERE:


-- Exercise 2.5
-- Select the 3 most recently hired employees (show firstname, lastname, hiredate).

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 3: Basic Aggregate Functions
-- ------------------------------------------------------------

-- Exercise 2.6
-- Count the total number of employees.

-- YOUR QUERY HERE:


-- Exercise 2.7
-- Find the highest, lowest, and average salary across all employees.

-- YOUR QUERY HERE:


-- Exercise 2.8
-- Find the total value of all order details (quantity * unitprice).
-- Hint: SUM can work on expressions, not just columns.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 4: Aliases — AS
-- ------------------------------------------------------------

-- Exercise 2.9
-- Select each employee's firstname and lastname, and calculate their
-- monthly salary (annual salary / 12). Alias the result as monthly_salary.

-- YOUR QUERY HERE:


-- Exercise 2.10 (Challenge)
-- Show the most expensive product and the least expensive product
-- in a single query. Alias them as most_expensive and least_expensive.

-- YOUR QUERY HERE:
