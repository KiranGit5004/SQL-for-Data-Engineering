# SQL Server Constraints

## 1. What are Constraints?

Constraints are rules applied to table columns to maintain the accuracy, validity, and integrity of data in a database.

**Example:** An employee's salary should not be negative, and every employee must have a unique Employee ID.

## 2. Why do we use Constraints?

- To maintain data accuracy.
- To prevent invalid data.
- To avoid duplicate records.
- To maintain relationships between tables.
- To enforce business rules.
- To maintain data integrity.

## 3. Types of Constraints

SQL Server provides six commonly used constraints:

1. NOT NULL
2. UNIQUE
3. PRIMARY KEY
4. FOREIGN KEY
5. CHECK
6. DEFAULT

---

## 4. NOT NULL Constraint

**Definition:** NOT NULL ensures that a column cannot store NULL values.

It makes a column mandatory.

**Syntax:**
```sql
CREATE TABLE Employee
(
    EMP_ID INT NOT NULL,
    EMP_NAME VARCHAR(50) NOT NULL,
    SALARY DECIMAL(10,2)
);
```

**Explanation:**
- EMP_ID cannot contain NULL.
- EMP_NAME cannot contain NULL.
- SALARY can contain NULL because no NOT NULL constraint is applied.

**Real-world example:** Employee name should be mandatory when creating an employee record.

---

## 5. UNIQUE Constraint

**Definition:** UNIQUE ensures that all values in a column or combination of columns are unique.

It prevents duplicate values.

**Syntax:**
```sql
CREATE TABLE Employee
(
    EMP_ID INT,
    EMAIL VARCHAR(100) UNIQUE
);
```

**Example:**
```sql
INSERT INTO Employee VALUES (101, 'abc@gmail.com');

-- Duplicate email: rejected
INSERT INTO Employee VALUES (102, 'abc@gmail.com');
```

**Important points:**
- A table can have multiple UNIQUE constraints.
- SQL Server creates a unique index to enforce a UNIQUE constraint.
- SQL Server allows only one NULL value in a single-column UNIQUE constraint.
- A UNIQUE constraint can contain multiple columns.

---

## 6. PRIMARY KEY Constraint

**Definition:** PRIMARY KEY uniquely identifies each record in a table.

It combines two rules:
- It does not allow duplicate values.
- It does not allow NULL values.

**Syntax:**
```sql
CREATE TABLE Employee
(
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50),
    SALARY DECIMAL(10,2)
);
```

**Important points:**
- A table can have only one PRIMARY KEY constraint.
- A primary key can contain one or multiple columns.
- SQL Server automatically creates a unique index to enforce a primary key.
- It is commonly referenced by foreign keys in other tables.

### Composite Primary Key

**Definition:** A primary key created using two or more columns is called a composite primary key.

**Example:**
```sql
CREATE TABLE StudentCourse
(
    STUDENT_ID INT,
    COURSE_ID INT,
    ENROLL_DATE DATE,

    CONSTRAINT PK_StudentCourse
    PRIMARY KEY (STUDENT_ID, COURSE_ID)
);
```

Here, the combination of STUDENT_ID and COURSE_ID must be unique.

The same student can enroll in different courses, but the same student cannot be enrolled in the same course twice.

---

## 7. FOREIGN KEY Constraint

**Definition:** A FOREIGN KEY creates a relationship between two tables and maintains referential integrity.

It ensures that a value in the child table refers to an existing key value in the parent table, or is NULL if NULL is allowed.

**Example:**
```sql
CREATE TABLE Department
(
    DEPT_ID INT PRIMARY KEY,
    DEPT_NAME VARCHAR(50)
);

CREATE TABLE Employee
(
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50),
    DEPT_ID INT,

    FOREIGN KEY (DEPT_ID) REFERENCES Department(DEPT_ID)
);
```

**Explanation:**
- Department is the parent table.
- Employee is the child table.
- DEPT_ID is the primary key in Department.
- DEPT_ID is the foreign key in Employee.

**Important points:**
- A table can have multiple foreign keys.
- A foreign key can reference a primary key or a suitable UNIQUE key.
- Duplicate foreign key values are allowed.
- NULL is allowed in a foreign key column unless NOT NULL is also applied.
- SQL Server prevents deleting or updating a referenced parent key when that action would violate the relationship, unless a suitable cascading action is defined.

### ON DELETE and ON UPDATE

These options define what happens to child records when a referenced parent key is deleted or updated.

**CASCADE:** Automatically deletes or updates matching child records.

**SET NULL:** Sets the child foreign key to NULL. The column must allow NULL.

**SET DEFAULT:** Sets the child foreign key to its default value. That value must satisfy the foreign key relationship.

**NO ACTION:** Rejects the parent delete or update if matching child records exist. This is the default behavior.

Example:
```sql
FOREIGN KEY (DEPT_ID)
REFERENCES Department(DEPT_ID)
ON DELETE CASCADE
```

---

## 8. CHECK Constraint

**Definition:** CHECK ensures that values inserted or updated in a column satisfy a specified condition.

**Syntax:**
```sql
CREATE TABLE Employee
(
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50),
    AGE INT CHECK (AGE >= 18),
    SALARY DECIMAL(10,2) CHECK (SALARY > 0)
);
```

**Explanation:**
- AGE must be at least 18.
- SALARY must be greater than zero.

**Example:**
```sql
INSERT INTO Employee
VALUES (101, 'Rahul', 22, 35000);
```

This record is valid.

```sql
INSERT INTO Employee
VALUES (102, 'Amit', 16, 30000);
```

This record is rejected because AGE is less than 18.

**Important points:**
- CHECK can be applied to one or multiple columns.
- It validates data during INSERT and UPDATE.
- A CHECK expression that evaluates to UNKNOWN because of NULL does not reject the row. Use NOT NULL as well when NULL must be prohibited.

---

## 9. DEFAULT Constraint

**Definition:** DEFAULT automatically inserts a predefined value when an INSERT statement does not provide a value for that column.

**Syntax:**
```sql
CREATE TABLE Employee
(
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(50),
    CITY VARCHAR(50) DEFAULT 'Pune'
);
```

**Example:**
```sql
INSERT INTO Employee (EMP_ID, EMP_NAME)
VALUES (101, 'Rahul');
```

Result: CITY will automatically contain `Pune`.

**Important points:**
- DEFAULT is used when a column is omitted from the INSERT statement or the DEFAULT keyword is specified.
- Explicitly inserting NULL does not activate the default.
- A table can have multiple DEFAULT constraints.

---

## 10. IDENTITY Property

**Definition:** IDENTITY automatically generates numeric values when new records are inserted.

It is a column property, not technically a constraint.

**Syntax:**
```sql
CREATE TABLE Employee
(
    EMP_ID INT IDENTITY(1,1) PRIMARY KEY,
    EMP_NAME VARCHAR(50)
);
```

**Explanation:**

`IDENTITY(seed, increment)`

- Seed: Starting value.
- Increment: Value added for each generated identity value.

Example:
```sql
IDENTITY(1,1)
```

Generated values: 1, 2, 3, 4, 5...

```sql
IDENTITY(100,10)
```

Generated values: 100, 110, 120, 130...

**Important points:**
- A table can have only one IDENTITY column.
- IDENTITY does not automatically guarantee uniqueness; use PRIMARY KEY or UNIQUE when uniqueness is required.
- Gaps can occur in identity values.
- IDENTITY values are not guaranteed to be gap-free or to represent an exact row count.

---

## 11. Adding Constraints to an Existing Table

We can add constraints using ALTER TABLE.

**Add NOT NULL:**
```sql
ALTER TABLE Employee
ALTER COLUMN EMP_NAME VARCHAR(50) NOT NULL;
```

This works only when existing rows do not contain NULL in EMP_NAME.

**Add UNIQUE:**
```sql
ALTER TABLE Employee
ADD CONSTRAINT UQ_Employee_Email UNIQUE (EMAIL);
```

**Add PRIMARY KEY:**
```sql
ALTER TABLE Employee
ADD CONSTRAINT PK_Employee PRIMARY KEY (EMP_ID);
```

Existing EMP_ID values must be unique and non-NULL.

**Add FOREIGN KEY:**
```sql
ALTER TABLE Employee
ADD CONSTRAINT FK_Employee_Department
FOREIGN KEY (DEPT_ID)
REFERENCES Department(DEPT_ID);
```

Existing non-NULL DEPT_ID values must match Department records.

**Add CHECK:**
```sql
ALTER TABLE Employee
ADD CONSTRAINT CHK_Employee_Salary
CHECK (SALARY > 0);
```

**Add DEFAULT:**
```sql
ALTER TABLE Employee
ADD CONSTRAINT DF_Employee_City
DEFAULT 'Pune' FOR CITY;
```

---

## 12. Dropping Constraints

Use ALTER TABLE with DROP CONSTRAINT.

**Syntax:**
```sql
ALTER TABLE Employee
DROP CONSTRAINT Constraint_Name;
```

**Examples:**
```sql
ALTER TABLE Employee
DROP CONSTRAINT UQ_Employee_Email;

ALTER TABLE Employee
DROP CONSTRAINT FK_Employee_Department;

ALTER TABLE Employee
DROP CONSTRAINT CHK_Employee_Salary;
```

Note: To drop a PRIMARY KEY or UNIQUE constraint, you may first need to remove foreign keys or other dependencies that rely on it.

---

## 13. PRIMARY KEY vs UNIQUE

| PRIMARY KEY | UNIQUE |
|---|---|
| Uniquely identifies each row | Prevents duplicate values |
| Does not allow NULL | SQL Server allows one NULL in a single-column UNIQUE constraint |
| Only one per table | Multiple per table |
| Creates a unique index | Creates a unique index |

## 14. CHECK vs DEFAULT

| CHECK | DEFAULT |
|---|---|
| Validates a condition | Supplies a default value |
| Rejects values that violate the condition | Applies when a value is omitted or DEFAULT is specified |
| Example: AGE >= 18 | Example: CITY = 'Pune' |


## Real-World Example

Consider an employee management system.

| Column | Rule |
|---|---|
| EMP_ID | PRIMARY KEY |
| EMP_NAME | NOT NULL |
| EMAIL | UNIQUE |
| AGE | CHECK (AGE >= 18) |
| SALARY | CHECK (SALARY > 0) |
| CITY | DEFAULT 'Pune' |
| DEPT_ID | FOREIGN KEY |

## Interview Questions

1. What are constraints in SQL?
2. Why do we use constraints?
3. What are the six main SQL constraints?
4. What is the difference between PRIMARY KEY and UNIQUE?
5. Can a table have multiple primary keys?
6. Can a table have multiple foreign keys?
7. What is a composite primary key?
8. What is referential integrity?
9. What happens when we delete a parent record that has child records?
10. What is the difference between CHECK and DEFAULT?
11. Can a foreign key contain duplicate values?
12. Can a foreign key contain NULL?
13. Can we add constraints to an existing table?
14. How do we drop a constraint?
15. Is IDENTITY a constraint?
16. Does IDENTITY guarantee unique values?
17. What happens if existing records violate a newly added constraint?
18. What is ON DELETE CASCADE?
19. What is the difference between NO ACTION and CASCADE?
20. Can a UNIQUE constraint contain NULL in SQL Server?

---
