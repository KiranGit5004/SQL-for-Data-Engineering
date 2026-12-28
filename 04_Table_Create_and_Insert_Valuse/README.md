# Create Table & Insert Data

## 1. Creating a Table with Constraints

We can apply constraints while creating a table.

**Example:**
```sql
CREATE TABLE Employee
(
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100) UNIQUE,
    AGE INT CHECK (AGE >= 18),
    SALARY DECIMAL(10,2) DEFAULT 25000
);
```

**Explanation:**
- PRIMARY KEY: Uniquely identifies each employee.
- NOT NULL: Employee name is mandatory.
- UNIQUE: Email must not be duplicated.
- CHECK: Age must be at least 18.
- DEFAULT: Salary is set to 25000 when omitted.

## 2. CREATE TABLE Using Another Table

SQL Server supports creating a new table using an existing table's structure and data.

### A. SELECT INTO

**Definition:** SELECT INTO creates a new table and copies the selected data into it.

**Syntax:**
```sql
SELECT *
INTO New_Table
FROM Existing_Table;
```

**Example:**
```sql
SELECT *
INTO Employee_Backup
FROM Employee;
```

This creates Employee_Backup and copies all rows and selected columns from Employee.

**Copy selected columns:**
```sql
SELECT EMP_ID, EMP_NAME
INTO Employee_Details
FROM Employee;
```

**Create an empty table with selected columns:**
```sql
SELECT *
INTO Employee_Empty
FROM Employee
WHERE 1 = 0;
```

**Important points:**
- SELECT INTO creates a new table.
- It copies the selected data.
- It does not copy the original table's indexes, primary keys, foreign keys, triggers or most constraints.
- The destination table must not already exist.

### B. CREATE TABLE with LIKE

Some database systems support:
```sql
CREATE TABLE New_Table LIKE Existing_Table;
```

**Important:** SQL Server does not support CREATE TABLE LIKE. Use SELECT INTO or explicitly define the table structure instead.

## 3. INSERT Statement

**Definition:**

INSERT INTO is a DML (Data Manipulation Language) command used to insert new records into a table.

### A. Insert All Column Values

**Syntax:**
```sql
INSERT INTO Table_Name
VALUES (Value1, Value2, Value3);
```

**Example:**
```sql
INSERT INTO Employee
VALUES (101, 'Rahul', 'Data Analyst', 35000);
```

The values must follow the table's column order.

### B. Insert Data into Selected Columns

**Syntax:**
```sql
INSERT INTO Table_Name (Column1, Column2)
VALUES (Value1, Value2);
```

**Example:**
```sql
INSERT INTO Employee (EMP_ID, EMP_NAME)
VALUES (102, 'Amit');
```

Columns not included in the statement receive their default value or NULL, if allowed. If a column is NOT NULL and has no default, the INSERT fails.

### C. Insert Multiple Records

We can insert multiple rows in one INSERT statement.

**Example:**
```sql
INSERT INTO Employee
(EMP_ID, EMP_NAME, DESIGNATION, SALARY)
VALUES
(103, 'Priya', 'Developer', 40000),
(104, 'Neha', 'Tester', 30000),
(105, 'Rohit', 'Data Engineer', 45000);
```

This inserts three records in one statement.

### D. Insert Using DEFAULT

**Example:**
```sql
INSERT INTO Employee
(EMP_ID, EMP_NAME, DESIGNATION, SALARY)
VALUES
(106, 'Sneha', 'Analyst', DEFAULT);
```

The DEFAULT keyword uses the default value defined for the column.

### E. Insert NULL Values

**Example:**
```sql
INSERT INTO Employee
(EMP_ID, EMP_NAME, DESIGNATION, SALARY)
VALUES
(107, 'Karan', NULL, 28000);
```

This works only if DESIGNATION allows NULL.

## 4. INSERT INTO SELECT

**Definition:**

INSERT INTO SELECT is used to copy records from an existing table into another existing table.

Unlike SELECT INTO, the destination table must already exist.

**Syntax:**
```sql
INSERT INTO Destination_Table (Column1, Column2)
SELECT Column1, Column2
FROM Source_Table;
```

**Example:**
```sql
INSERT INTO Employee_Backup
(EMP_ID, EMP_NAME, DESIGNATION, SALARY)
SELECT EMP_ID, EMP_NAME, DESIGNATION, SALARY
FROM Employee;
```

**Important points:**
- Source and destination column data types must be compatible.
- Column order and number of values must match.
- Destination constraints must be satisfied.
- Duplicate rows can be inserted unless prevented by a constraint or filtered by the query.

## Difference Between SELECT INTO and INSERT INTO SELECT

| SELECT INTO | INSERT INTO SELECT |
|---|---|
| Creates a new table | Inserts into an existing table |
| Copies selected data | Copies selected data |
| Destination table must not exist | Destination table must exist |
| Does not copy most constraints and indexes | Existing destination constraints remain active |

## 5. Viewing Table Structure

### A. Using sp_help
```sql
EXEC sp_help 'Employee';
```

Displays information about the table, including columns, data types, indexes and constraints.

### B. Using INFORMATION_SCHEMA
```sql
SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Employee';
```

Displays column information.

### C. Using sys.tables
```sql
SELECT *
FROM sys.tables;
```

Displays tables in the current database.

## 6. Common Errors While Creating Tables and Inserting Data

**1. Table already exists**

Occurs when trying to create a table that already exists.

Solution:
```sql
DROP TABLE IF EXISTS Employee;
```

Use DROP only when you actually want to remove the existing table and its data.

**2. Duplicate primary key**

Occurs when inserting a primary key value that already exists.

**3. Cannot insert NULL**

Occurs when inserting NULL into a NOT NULL column.

**4. String or binary data would be truncated**

Occurs when the inserted value is longer than the column's permitted length.

**5. Conversion failed**

Occurs when SQL Server cannot convert a supplied value to the target data type.

**6. Column name or number of supplied values does not match table definition**

Occurs when the INSERT column list and supplied values do not match.

