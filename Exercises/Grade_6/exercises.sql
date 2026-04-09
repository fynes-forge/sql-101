-- ============================================================
-- SQL 101 | Grade 6: Advanced Functions and Expressions
-- ============================================================
-- Prerequisites: Complete Grades 1-5 before starting here.
-- Tip: See Resources/tips.md for function quick reference.
-- ============================================================


-- ------------------------------------------------------------
-- Lesson 1: String Functions
-- ------------------------------------------------------------

-- Exercise 6.1
-- Select all employees' full names as a single column called full_name,
-- formatted as "Lastname, Firstname" (e.g., "Johnson, Alice").

-- YOUR QUERY HERE:


-- Exercise 6.2
-- Find all customers whose email address ends in '@email.com'.
-- Show their full name and email.

-- YOUR QUERY HERE:


-- Exercise 6.3
-- Show all product names in UPPER CASE, along with their price.

-- YOUR QUERY HERE:


-- Exercise 6.4
-- Return the first 3 characters of each employee's lastname as an abbreviation.
-- Show: firstname, lastname, abbreviation.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 2: Date and Time Functions
-- ------------------------------------------------------------

-- Exercise 6.5
-- Show each employee's firstname, lastname, hiredate, and
-- calculate how many years they have been with the company.
-- Alias the result as years_at_company.
-- Tip: The exact function varies by engine — check tips.md.

-- YOUR QUERY HERE:


-- Exercise 6.6
-- Find all orders placed in 2024. Show orderid, customerid, and orderdate.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 3: Mathematical Functions
-- ------------------------------------------------------------

-- Exercise 6.7
-- Show each product's name, price, and the price rounded to the
-- nearest whole number. Alias as rounded_price.

-- YOUR QUERY HERE:


-- Exercise 6.8
-- Calculate each employee's monthly salary (annual / 12) rounded to 2 decimal places.
-- Show: firstname, lastname, monthly_salary.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 4: CASE Statements
-- ------------------------------------------------------------

-- Exercise 6.9
-- Categorise all employees into salary bands using CASE:
--   'Junior'  — salary < 55000
--   'Mid'     — salary between 55000 and 75000
--   'Senior'  — salary > 75000
-- Show: firstname, lastname, salary, salary_band.

-- YOUR QUERY HERE:


-- Exercise 6.10
-- Show each order's status with a friendly label using CASE:
--   'delivered'  → 'Completed'
--   'shipped'    → 'On the way'
--   'pending'    → 'Processing'
--   'cancelled'  → 'Cancelled'
--   anything else → 'Unknown'
-- Show: orderid, orderdate, status, status_label.

-- YOUR QUERY HERE:


-- Exercise 6.11 (Challenge)
-- Use CASE inside an aggregate function:
-- Count how many orders are 'delivered', 'pending', and 'cancelled'
-- in three separate columns in a single query.

-- YOUR QUERY HERE:
