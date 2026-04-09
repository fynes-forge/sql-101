-- ============================================================
-- SQL 101 — Database Schema & Seed Data
-- SQL Server (T-SQL) Variant
-- ============================================================

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'SQL101')
    CREATE DATABASE SQL101;
GO

USE SQL101;
GO

-- ============================================================
-- LOOKUP / REFERENCE TABLES
-- ============================================================

IF OBJECT_ID('addresstype', 'U') IS NULL
CREATE TABLE addresstype (
    addresstypeid   INT PRIMARY KEY,
    addresstype     VARCHAR(50) NOT NULL UNIQUE
);
GO

IF OBJECT_ID('categories', 'U') IS NULL
CREATE TABLE categories (
    categoryid      INT PRIMARY KEY,
    categoryname    VARCHAR(100) NOT NULL UNIQUE,
    description     VARCHAR(255)
);
GO

-- ============================================================
-- CORE ENTITY TABLES
-- ============================================================

IF OBJECT_ID('departments', 'U') IS NULL
CREATE TABLE departments (
    departmentid    INT PRIMARY KEY,
    departmentname  VARCHAR(100) NOT NULL UNIQUE
);
GO

IF OBJECT_ID('employees', 'U') IS NULL
CREATE TABLE employees (
    employeeid          INT PRIMARY KEY,
    firstname           VARCHAR(50)     NOT NULL,
    lastname            VARCHAR(50)     NOT NULL,
    departmentid        INT             REFERENCES departments(departmentid),
    salary              DECIMAL(10,2)   NOT NULL,
    hiredate            DATE            NOT NULL,
    contractenddate     DATE,
    yearsofexperience   INT             DEFAULT 0
);
GO

IF OBJECT_ID('customers', 'U') IS NULL
CREATE TABLE customers (
    customerid      INT PRIMARY KEY,
    firstname       VARCHAR(50)     NOT NULL,
    lastname        VARCHAR(50)     NOT NULL,
    email           VARCHAR(100)    NOT NULL UNIQUE
);
GO

IF OBJECT_ID('address', 'U') IS NULL
CREATE TABLE address (
    addressid       INT PRIMARY KEY,
    customerid      INT             NOT NULL REFERENCES customers(customerid),
    addresstypeid   INT             NOT NULL REFERENCES addresstype(addresstypeid),
    address         VARCHAR(200)    NOT NULL,
    city            VARCHAR(100)    NOT NULL,
    postcode        VARCHAR(20)     NOT NULL
);
GO

IF OBJECT_ID('products', 'U') IS NULL
CREATE TABLE products (
    productid       INT PRIMARY KEY,
    productname     VARCHAR(100)    NOT NULL,
    categoryid      INT             REFERENCES categories(categoryid),
    price           DECIMAL(10,2)   NOT NULL,
    stockquantity   INT             DEFAULT 0
);
GO

IF OBJECT_ID('orders', 'U') IS NULL
CREATE TABLE orders (
    orderid         INT PRIMARY KEY,
    customerid      INT         NOT NULL REFERENCES customers(customerid),
    orderdate       DATE        NOT NULL,
    status          VARCHAR(20) DEFAULT 'pending'
);
GO

IF OBJECT_ID('orderdetails', 'U') IS NULL
CREATE TABLE orderdetails (
    orderdetailid   INT PRIMARY KEY,
    orderid         INT             NOT NULL REFERENCES orders(orderid),
    productid       INT             NOT NULL REFERENCES products(productid),
    quantity        INT             NOT NULL CHECK (quantity > 0),
    unitprice       DECIMAL(10,2)   NOT NULL
);
GO

-- ============================================================
-- SEED DATA
-- Run the inserts from Create_Database.sql below this line.
-- They are identical and compatible with T-SQL.
-- ============================================================

INSERT INTO addresstype VALUES (1,'Home'),(2,'Work'),(3,'Billing'),(4,'Shipping');

INSERT INTO departments VALUES
    (1,'HR'),(2,'IT'),(3,'Finance'),(4,'Marketing'),
    (5,'Operations'),(6,'Sales'),(7,'Legal'),(8,'Engineering');

-- (paste remaining inserts from Create_Database.sql here)
