-- ============================================================
-- SQL 101 | Grade 8: Transactions, Locking & Window Functions
-- ============================================================
-- Prerequisites: Complete Grades 1-7 before starting here.
-- ============================================================


-- ------------------------------------------------------------
-- Lesson 1: Transactions
-- ------------------------------------------------------------

-- Exercise 8.1
-- Write a transaction that:
--   1. Inserts a new customer
--   2. Inserts an order for that customer
--   3. Inserts at least one order detail for that order
-- Commit the transaction only if all three inserts succeed.

-- YOUR QUERY HERE:


-- Exercise 8.2
-- Write a transaction that attempts to update a salary,
-- but rolls back the change. Verify the salary was NOT changed
-- with a SELECT after the rollback.

-- YOUR TRANSACTION:

-- YOUR VERIFICATION SELECT:


-- Exercise 8.3 (Challenge)
-- Write a transaction that transfers stock between two products:
--   - Decrease stockquantity by 10 for product 1
--   - Increase stockquantity by 10 for product 2
-- Use a single transaction to ensure both happen or neither does.

-- YOUR QUERY HERE:


-- ------------------------------------------------------------
-- Lesson 2: Locking and Concurrency
-- ------------------------------------------------------------

-- Exercise 8.4
-- Write a SELECT statement that uses a read-committed isolation hint
-- (syntax varies by engine). Add a comment explaining what this prevents.

-- YOUR QUERY HERE:

-- EXPLANATION:
-- (write what isolation level this uses and what problem it prevents)


-- ------------------------------------------------------------
-- Lesson 3: Window Functions
-- ------------------------------------------------------------

-- Exercise 8.5
-- Use ROW_NUMBER() to assign a unique row number to each employee,
-- ordered by salary descending.
-- Show: row_num, firstname, lastname, salary.

-- YOUR QUERY HERE:


-- Exercise 8.6
-- Use RANK() to rank employees by salary within each department.
-- Employees with the same salary should share the same rank.
-- Show: departmentid, firstname, lastname, salary, salary_rank.

-- YOUR QUERY HERE:


-- Exercise 8.7
-- Use NTILE(4) to split all employees into 4 salary quartiles.
-- Show: firstname, lastname, salary, quartile.

-- YOUR QUERY HERE:


-- Exercise 8.8 (Challenge)
-- Use a window function to show each employee's salary alongside
-- the running total of all salaries (ordered by hiredate ascending).
-- Show: firstname, hiredate, salary, running_total.

-- YOUR QUERY HERE:


-- Exercise 8.9 (Challenge)
-- For each order, show the order value (sum of quantity * unitprice)
-- and the cumulative order value across all orders ordered by orderdate.
-- Show: orderid, orderdate, order_value, cumulative_value.

-- YOUR QUERY HERE:
