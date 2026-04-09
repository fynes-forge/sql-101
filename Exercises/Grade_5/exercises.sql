-- ============================================================
-- SQL 101 | Grade 5: Database Design and DDL
-- ============================================================
-- Prerequisites: Complete Grades 1-4 before starting here.
-- ============================================================


-- ------------------------------------------------------------
-- Lesson 1: Creating Tables — CREATE TABLE
-- ------------------------------------------------------------

-- Exercise 5.1
-- Create a new table called employee_contact that joins to employees.
-- It must include at minimum: phone number and email.
-- You may add other contact fields you think are useful.
-- Ensure it has a proper primary key and a foreign key to employees.

-- YOUR QUERY HERE:


-- Exercise 5.2
-- Create a new table called customer_loyalty that links to
-- both customers and orders.
-- It must include a way to track loyalty points.

-- YOUR QUERY HERE:


-- Exercise 5.3
-- Create a new table called inventory that links to products
-- and tracks the quantity of each product.

-- YOUR QUERY HERE:


-- Exercise 5.4 (Challenge)
-- Create a table called sales that links to orderdetails.
-- It must have a column called salesamount.
-- After creating the table, populate it: for every row in orderdetails,
-- insert the sum of (quantity * unitprice) as the salesamount.
-- Tip: Use INSERT INTO ... SELECT.

-- CREATE:

-- POPULATE:


-- ------------------------------------------------------------
-- Lesson 2: Altering Tables — ALTER TABLE
-- ------------------------------------------------------------

-- Exercise 5.5
-- Add a column called notes (VARCHAR 255) to the orders table.

-- YOUR QUERY HERE:


-- Exercise 5.6
-- Add a column called discount_percent (DECIMAL 5,2, default 0)
-- to the products table.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 3: Dropping Tables — DROP TABLE
-- ------------------------------------------------------------

-- Exercise 5.7
-- Drop the customer_loyalty table you created in Exercise 5.2.
-- Tip: Use IF EXISTS to avoid an error if it doesn't exist.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 4: Constraints
-- ------------------------------------------------------------

-- Exercise 5.8
-- Create a table called product_reviews with the following rules:
--   - reviewid: primary key
--   - productid: foreign key to products
--   - customerid: foreign key to customers
--   - rating: integer, must be between 1 and 5 (use CHECK)
--   - reviewtext: optional text
--   - reviewdate: date, defaults to today

-- YOUR QUERY HERE:


-- Exercise 5.9 (Challenge)
-- Add a UNIQUE constraint to employee_contact so that
-- no two employees can share the same email address.
-- Tip: You can use ALTER TABLE ... ADD CONSTRAINT.

-- YOUR QUERY HERE:
