-- =============================================
-- CREATE TABLE & INSERT DATA
-- SQL SERVER (T-SQL)
-- =============================================

USE SQL_Learning;
GO

-- =============================================
-- QUERY 1: CREATE TABLE USING CONSTRAINTS
-- =============================================

CREATE TABLE Employee
(
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100) UNIQUE,
    DESIGNATION VARCHAR(50),
    SALARY DECIMAL(10,2) CHECK (SALARY > 0),
    CITY VARCHAR(50) DEFAULT 'Nashik'
);


-- =============================================
-- QUERY 2: INSERT SINGLE AND MULTIPLE RECORDS
-- =============================================

-- Method 1: Insert single record
INSERT INTO Employee
VALUES (101, 'Rahul', 'rahul@gmail.com',
        'Data Analyst', 35000, 'Pune');

-- Method 2: Insert multiple records
INSERT INTO Employee
VALUES
(102, 'Amit', 'amit@gmail.com', 'Data Engineer', 45000, 'Mumbai'),
(103, 'Priya', 'priya@gmail.com', 'Developer', 40000, 'Nashik'),
(104, 'Neha', 'neha@gmail.com', 'Tester', 30000, 'Pune');

-- Method 3: Insert selected columns
-- CITY will automatically use DEFAULT 'Nashik'
INSERT INTO Employee
(EMP_ID, EMP_NAME, EMAIL, DESIGNATION, SALARY)
VALUES
(105, 'Rohit', 'rohit@gmail.com', 'Cloud Engineer', 50000);


-- =============================================
-- QUERY 3: DISPLAY TABLE DATA
-- =============================================

SELECT * FROM Employee;

