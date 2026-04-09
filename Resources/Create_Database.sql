-- ============================================================
-- SQL 101 — Database Schema & Seed Data
-- Compatible with: DuckDB, PostgreSQL
-- For MySQL see: Create_Database_MySQL.sql
-- For SQL Server see: Create_Database_MSSQL.sql
-- ============================================================

-- Run this entire script in one transaction.
-- In DuckDB you must select all and execute together.

CREATE SCHEMA IF NOT EXISTS SQL101;
USE SQL101;

-- ============================================================
-- LOOKUP / REFERENCE TABLES
-- ============================================================

CREATE TABLE IF NOT EXISTS addresstype (
    addresstypeid   INTEGER PRIMARY KEY,
    addresstype     VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS categories (
    categoryid      INTEGER PRIMARY KEY,
    categoryname    VARCHAR(100) NOT NULL UNIQUE,
    description     VARCHAR(255)
);

-- ============================================================
-- CORE ENTITY TABLES
-- ============================================================

CREATE TABLE IF NOT EXISTS departments (
    departmentid    INTEGER PRIMARY KEY,
    departmentname  VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS employees (
    employeeid        INTEGER PRIMARY KEY,
    firstname         VARCHAR(50)    NOT NULL,
    lastname          VARCHAR(50)    NOT NULL,
    departmentid      INTEGER        REFERENCES departments(departmentid),
    salary            DECIMAL(10,2)  NOT NULL,
    hiredate          DATE           NOT NULL,
    contractenddate   DATE,                        -- NULL means currently active
    yearsofexperience INTEGER        DEFAULT 0
);

CREATE TABLE IF NOT EXISTS customers (
    customerid      INTEGER PRIMARY KEY,
    firstname       VARCHAR(50)  NOT NULL,
    lastname        VARCHAR(50)  NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS address (
    addressid       INTEGER PRIMARY KEY,
    customerid      INTEGER      NOT NULL REFERENCES customers(customerid),
    addresstypeid   INTEGER      NOT NULL REFERENCES addresstype(addresstypeid),
    address         VARCHAR(200) NOT NULL,
    city            VARCHAR(100) NOT NULL,
    postcode        VARCHAR(20)  NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    productid       INTEGER PRIMARY KEY,
    productname     VARCHAR(100)   NOT NULL,
    categoryid      INTEGER        REFERENCES categories(categoryid),
    price           DECIMAL(10,2)  NOT NULL,
    stockquantity   INTEGER        DEFAULT 0
);

-- ============================================================
-- TRANSACTIONAL TABLES
-- ============================================================

CREATE TABLE IF NOT EXISTS orders (
    orderid         INTEGER PRIMARY KEY,
    customerid      INTEGER  NOT NULL REFERENCES customers(customerid),
    orderdate       DATE     NOT NULL,
    status          VARCHAR(20) DEFAULT 'pending'  -- pending / shipped / delivered / cancelled
);

CREATE TABLE IF NOT EXISTS orderdetails (
    orderdetailid   INTEGER PRIMARY KEY,
    orderid         INTEGER        NOT NULL REFERENCES orders(orderid),
    productid       INTEGER        NOT NULL REFERENCES products(productid),
    quantity        INTEGER        NOT NULL CHECK (quantity > 0),
    unitprice       DECIMAL(10,2)  NOT NULL
);

-- ============================================================
-- SEED DATA — Address Types
-- ============================================================

INSERT INTO addresstype VALUES
    (1, 'Home'),
    (2, 'Work'),
    (3, 'Billing'),
    (4, 'Shipping');

-- ============================================================
-- SEED DATA — Departments
-- ============================================================

INSERT INTO departments VALUES
    (1,  'HR'),
    (2,  'IT'),
    (3,  'Finance'),
    (4,  'Marketing'),
    (5,  'Operations'),
    (6,  'Sales'),
    (7,  'Legal'),
    (8,  'Engineering');

-- ============================================================
-- SEED DATA — Employees  (mix of active and contracted out)
-- ============================================================

INSERT INTO employees (employeeid, firstname, lastname, departmentid, salary, hiredate, contractenddate, yearsofexperience) VALUES
    (1,  'Alice',   'Johnson',   1,  48000.00, '2018-03-12', NULL,         7),
    (2,  'Bob',     'Smith',     2,  72000.00, '2019-07-22', NULL,         6),
    (3,  'Carol',   'Williams',  3,  55000.00, '2020-01-05', NULL,         5),
    (4,  'David',   'Brown',     2,  68000.00, '2017-11-30', NULL,         8),
    (5,  'Eve',     'Jones',     4,  51000.00, '2021-04-18', '2024-04-18', 4),
    (6,  'Frank',   'Garcia',    5,  60000.00, '2016-09-01', NULL,         9),
    (7,  'Grace',   'Martinez',  6,  75000.00, '2022-06-14', NULL,         3),
    (8,  'Henry',   'Davis',     3,  58000.00, '2015-02-28', NULL,         10),
    (9,  'Iris',    'Wilson',    1,  47000.00, '2023-08-07', NULL,         2),
    (10, 'Jack',    'Anderson',  2,  80000.00, '2014-12-15', NULL,         11),
    (11, 'Karen',   'Taylor',    4,  53000.00, '2020-10-20', '2023-10-20', 5),
    (12, 'Liam',    'Thomas',    8,  90000.00, '2019-03-03', NULL,         6),
    (13, 'Mia',     'Harris',    8,  85000.00, '2018-07-17', NULL,         7),
    (14, 'Noah',    'Clark',     6,  71000.00, '2021-01-11', NULL,         4),
    (15, 'Olivia',  'Lewis',     7,  65000.00, '2017-05-23', NULL,         8),
    (16, 'Peter',   'Robinson',  5,  59000.00, '2022-09-09', NULL,         3),
    (17, 'Quinn',   'Walker',    2,  77000.00, '2016-04-04', NULL,         9),
    (18, 'Rachel',  'Hall',      3,  56000.00, '2020-12-01', NULL,         5),
    (19, 'Sam',     'Allen',     1,  46000.00, '2023-02-14', NULL,         2),
    (20, 'Tina',    'Young',     8,  92000.00, '2013-06-30', NULL,         12);

-- ============================================================
-- SEED DATA — Categories & Products
-- ============================================================

INSERT INTO categories VALUES
    (1, 'Electronics',  'Devices and gadgets'),
    (2, 'Clothing',     'Apparel and accessories'),
    (3, 'Books',        'Printed and digital books'),
    (4, 'Home & Garden','Furniture, tools, and garden supplies'),
    (5, 'Sports',       'Sporting goods and equipment');

INSERT INTO products (productid, productname, categoryid, price, stockquantity) VALUES
    (1,  'Wireless Headphones',   1, 79.99,  150),
    (2,  'Mechanical Keyboard',   1, 119.99,  80),
    (3,  'USB-C Hub',             1, 34.99,  200),
    (4,  'Running Shoes',         5, 89.99,   60),
    (5,  'Yoga Mat',              5, 24.99,  120),
    (6,  'SQL for Beginners',     3, 19.99,  300),
    (7,  'Data Engineering 101',  3, 29.99,  250),
    (8,  'Cotton T-Shirt',        2, 14.99,  500),
    (9,  'Denim Jeans',           2, 49.99,  180),
    (10, 'Garden Trowel Set',     4, 17.99,   90),
    (11, 'Smart Watch',           1, 199.99,  40),
    (12, 'Cycling Gloves',        5, 12.99,  110),
    (13, 'Desk Lamp',             4, 39.99,   75),
    (14, 'Novel: The Query',      3,  9.99,  400),
    (15, 'Hoodie',                2, 39.99,  220);

-- ============================================================
-- SEED DATA — Customers & Addresses
-- ============================================================

INSERT INTO customers VALUES
    (1,  'James',   'Wright',  'james.wright@email.com'),
    (2,  'Sophie',  'Turner',  'sophie.turner@email.com'),
    (3,  'Marcus',  'Lee',     'marcus.lee@email.com'),
    (4,  'Priya',   'Patel',   'priya.patel@email.com'),
    (5,  'Connor',  'Murphy',  'connor.murphy@email.com'),
    (6,  'Zoe',     'Chen',    'zoe.chen@email.com'),
    (7,  'Ryan',    'Scott',   'ryan.scott@email.com'),
    (8,  'Amara',   'Osei',    'amara.osei@email.com'),
    (9,  'Lucas',   'Novak',   'lucas.novak@email.com'),
    (10, 'Bella',   'Ross',    'bella.ross@email.com');

INSERT INTO address (addressid, customerid, addresstypeid, address, city, postcode) VALUES
    (1,  1, 1, '12 Oak Lane',        'London',     'E1 6RF'),
    (2,  1, 3, '12 Oak Lane',        'London',     'E1 6RF'),
    (3,  2, 1, '7 Maple Avenue',     'Manchester', 'M1 2AB'),
    (4,  3, 1, '33 Elm Street',      'Birmingham', 'B2 4CD'),
    (5,  4, 2, '5 Pine Road',        'Leeds',      'LS1 3EF'),
    (6,  5, 1, '88 Cedar Close',     'Bristol',    'BS1 5GH'),
    (7,  6, 1, '21 Birch Way',       'Glasgow',    'G1 1IJ'),
    (8,  7, 4, '64 Willow Drive',    'Edinburgh',  'EH1 2KL'),
    (9,  8, 1, '9 Ash Court',        'Sheffield',  'S1 2MN'),
    (10, 9, 1, '15 Sycamore Place',  'Liverpool',  'L1 8OP'),
    (11, 10,1, '3 Chestnut Grove',   'Nottingham', 'NG1 4QR');

-- ============================================================
-- SEED DATA — Orders & Order Details
-- ============================================================

INSERT INTO orders (orderid, customerid, orderdate, status) VALUES
    (1,  1, '2024-01-10', 'delivered'),
    (2,  2, '2024-01-15', 'delivered'),
    (3,  3, '2024-02-03', 'shipped'),
    (4,  4, '2024-02-20', 'delivered'),
    (5,  5, '2024-03-05', 'pending'),
    (6,  6, '2024-03-18', 'delivered'),
    (7,  7, '2024-04-01', 'cancelled'),
    (8,  8, '2024-04-22', 'shipped'),
    (9,  9, '2024-05-10', 'delivered'),
    (10, 10,'2024-05-28', 'pending'),
    (11, 1, '2024-06-14', 'delivered'),
    (12, 3, '2024-07-02', 'delivered');

INSERT INTO orderdetails (orderdetailid, orderid, productid, quantity, unitprice) VALUES
    (1,  1,  1,  1, 79.99),
    (2,  1,  6,  2, 19.99),
    (3,  2,  9,  1, 49.99),
    (4,  2,  8,  3, 14.99),
    (5,  3,  2,  1,119.99),
    (6,  3,  3,  2, 34.99),
    (7,  4, 11,  1,199.99),
    (8,  4, 13,  1, 39.99),
    (9,  5,  4,  2, 89.99),
    (10, 5,  5,  1, 24.99),
    (11, 6,  7,  1, 29.99),
    (12, 6, 14,  2,  9.99),
    (13, 7, 15,  1, 39.99),
    (14, 8, 12,  3, 12.99),
    (15, 9,  1,  1, 79.99),
    (16, 9,  2,  1,119.99),
    (17,10, 10,  2, 17.99),
    (18,11,  6,  1, 19.99),
    (19,11,  7,  1, 29.99),
    (20,12,  4,  1, 89.99);
