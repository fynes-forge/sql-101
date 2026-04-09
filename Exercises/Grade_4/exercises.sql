-- ============================================================
-- SQL 101 | Grade 4: Data Manipulation (DML)
-- ============================================================
-- Prerequisites: Complete Grades 1-3 before starting here.
-- ⚠️  IMPORTANT: Always run a SELECT first to check rows
--     before executing UPDATE or DELETE.
-- ============================================================


-- ------------------------------------------------------------
-- Lesson 1: Inserting Data — INSERT
-- ------------------------------------------------------------

-- Exercise 4.1
-- Insert 3 new employees who work in the IT department (departmentid = 2).
-- Give them realistic names, salaries, and hire dates.

-- YOUR QUERY HERE:


-- Exercise 4.2
-- Insert 5 new products that link to existing categories.
-- Make sure each product has a valid categoryid.

-- YOUR QUERY HERE:


-- Exercise 4.3
-- Insert 10 new customers. For 5 of those customers,
-- also insert at least one order each.
-- Tip: Insert the customers first, then insert the orders.

-- YOUR QUERY HERE (customers):


-- YOUR QUERY HERE (orders for 5 of those customers):


-- ------------------------------------------------------------
-- Lesson 2: Updating Data — UPDATE
-- ------------------------------------------------------------

-- Exercise 4.4
-- Give all employees in the Finance department (departmentid = 3)
-- a 10% salary increase.
-- Tip: Run SELECT first to verify which rows will be affected.

-- YOUR SELECT CHECK:

-- YOUR UPDATE:


-- Exercise 4.5
-- One of the products you inserted in Exercise 4.2 has been discontinued.
-- Set its stockquantity to 0.

-- YOUR QUERY HERE:


-- Exercise 4.6 (Challenge)
-- An order's status needs to be updated from 'pending' to 'shipped'.
-- Update any one pending order to 'shipped'.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 3: Deleting Data — DELETE
-- ------------------------------------------------------------

-- Exercise 4.7
-- Delete the customers you inserted in Exercise 4.3
-- who did NOT have any orders placed.
-- Tip: Use a subquery to find customerids that have no orders.

-- YOUR QUERY HERE:


-- Exercise 4.8 (Challenge)
-- Delete any order details where the quantity is 0.
-- (Check first — there may be none in the seed data,
--  which is good database hygiene!)

-- YOUR SELECT CHECK:

-- YOUR DELETE:
