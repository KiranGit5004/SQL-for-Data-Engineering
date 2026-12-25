# 02 - SQL Server Data Types

## 1. Introduction to Data Types

A **data type** defines the type of value that a column or variable can store in a SQL database.

It tells SQL Server what kind of data is allowed, how much storage is required, and how the data should be processed.

**Examples:**
- INT → Stores integer values.
- VARCHAR → Stores variable-length character values.
- DATE → Stores date values.
- DECIMAL → Stores exact numeric values.

## 2. Why Do We Use Data Types?

Data types are important for the following reasons:

1. **Data Accuracy:** Ensure that columns store the correct type of information.
2. **Storage Management:** Help manage database storage efficiently.
3. **Data Validation:** Prevent incompatible values from being stored.
4. **Performance:** Appropriate data types can improve query and storage efficiency.
5. **Data Operations:** Allow SQL Server to perform calculations and comparisons correctly.

## 3. Classification of SQL Server Data Types

SQL Server data types are classified into different categories.

| Category | Purpose | Examples |
|---|---|---|
| Numeric | Store numbers | INT, BIGINT, DECIMAL |
| Character String | Store text | CHAR, VARCHAR |
| Unicode String | Store Unicode text | NCHAR, NVARCHAR |
| Date and Time | Store dates and times | DATE, DATETIME2 |
| Binary | Store binary data | BINARY, VARBINARY |
| Special | Store specific types of data | BIT, XML, UNIQUEIDENTIFIER |

## 4. Numeric Data Types

Numeric data types are used to store numerical values.

### A. Integer Data Types

Integer data types store whole numbers without decimal points.

| Data Type | Storage | Range |
|---|---:|---|
| TINYINT | 1 byte | 0 to 255 |
| SMALLINT | 2 bytes | -32,768 to 32,767 |
| INT | 4 bytes | -2,147,483,648 to 2,147,483,647 |
| BIGINT | 8 bytes | -9.22 quintillion to +9.22 quintillion (approximately) |

**Use cases:**
- TINYINT → Small category numbers.
- SMALLINT → Small counting values.
- INT → Employee IDs, product quantities.
- BIGINT → Large transaction or event identifiers.

### B. Decimal and Approximate Numeric Data Types

| Data Type | Description |
|---|---|
| DECIMAL(p,s) | Stores exact numeric values with defined precision and scale. |
| NUMERIC(p,s) | Synonym for DECIMAL. |
| FLOAT(n) | Stores approximate floating-point values. |
| REAL | Approximate floating-point type equivalent to FLOAT(24). |

**Important terms:**

- Precision (p): Total number of digits.
- Scale (s): Number of digits after the decimal point.

For example, DECIMAL(10,2) supports 10 total digits, including 2 digits after the decimal point.

**Difference between DECIMAL and FLOAT:**

| DECIMAL | FLOAT |
|---|---|
| Exact numeric data type | Approximate numeric data type |
| Uses fixed precision and scale | Uses floating-point representation |
| Suitable for financial calculations | Suitable for scientific calculations |
| Predictable decimal precision | May have rounding differences |

**Important:** For salaries, prices, and financial amounts, DECIMAL is generally preferred over FLOAT.

## 5. Character String Data Types

Character string data types store non-Unicode text.

| Data Type | Description |
|---|---|
| CHAR(n) | Fixed-length character string |
| VARCHAR(n) | Variable-length character string |
| VARCHAR(MAX) | Variable-length character string with large capacity |
| TEXT | Legacy variable-length character type (deprecated) |

### CHAR vs VARCHAR

| CHAR | VARCHAR |
|---|---|
| Fixed-length storage | Variable-length storage |
| Uses declared length | Uses actual data length plus overhead |
| Suitable for fixed-length values | Suitable for variable-length values |
| Can waste space when values are shorter | Usually more storage-efficient for varying lengths |

**Example use cases:**

- CHAR(2) → Fixed-length country code.
- VARCHAR(50) → Employee name.
- VARCHAR(255) → Email address.
- VARCHAR(MAX) → Large text content.

**Important:** VARCHAR uses the character encoding associated with its SQL Server collation. It is not the general Unicode storage type.

## 6. Unicode String Data Types

Unicode data types are used to store Unicode character data, including text from multiple languages.

| Data Type | Description |
|---|---|
| NCHAR(n) | Fixed-length Unicode character string |
| NVARCHAR(n) | Variable-length Unicode character string |
| NVARCHAR(MAX) | Large variable-length Unicode string |
| NTEXT | Legacy Unicode text type (deprecated) |

### NCHAR vs NVARCHAR

| NCHAR | NVARCHAR |
|---|---|
| Fixed-length Unicode string | Variable-length Unicode string |
| Suitable for fixed-length values | Suitable for varying-length values |
| Can use more storage for shorter values | Generally more storage-efficient for varying lengths |

**Example use cases:**

- NCHAR(2) → Fixed-length language code.
- NVARCHAR(100) → Person's name in multiple languages.
- NVARCHAR(MAX) → Large Unicode text.

**Important points:**

- The N prefix is used before Unicode string literals when you want to ensure they are interpreted as Unicode.
- NCHAR and NVARCHAR use UTF-16 encoding in SQL Server.
- Their declared lengths are measured in byte-pairs, not necessarily in user-perceived characters.

## 7. Date and Time Data Types

Date and time data types are used to store dates, times, and timestamps.

| Data Type | Description | Example Format |
|---|---|---|
| DATE | Stores only date | YYYY-MM-DD |
| TIME | Stores only time | HH:MM:SS |
| DATETIME | Stores date and time | YYYY-MM-DD HH:MM:SS |

### Important Differences

**DATE vs DATETIME**

- DATE stores only the date.
- DATETIME stores both date and time.

## 8. Binary Data Types

Binary data types store data as binary values (bytes).

| Data Type | Description |
|---|---|
| BINARY(n) | Fixed-length binary data |
| VARBINARY(n) | Variable-length binary data |
| VARBINARY(MAX) | Large variable-length binary data |

**Use cases:**

- Storing binary identifiers.
- Storing file or document content.
- Storing images or other binary objects.

**Difference:**

- BINARY → Fixed length.
- VARBINARY → Variable length.
- VARBINARY(MAX) → Supports large binary values.

**Note:** SQL Server's IMAGE data type is deprecated. Use VARBINARY(MAX) for new development.

## How to Choose the Correct Data Type?

Choosing the correct data type is an important part of database design.

Consider these factors:

1. Type of information to be stored.
2. Expected range of values.
3. Required precision.
4. Storage requirements.
5. Whether Unicode support is required.
6. Expected operations on the data.

**Real-world examples:**

| Column | Recommended Data Type | Reason |
|---|---|---|
| Employee ID | INT | Whole-number identifier |
| Employee Name | NVARCHAR(100) | Supports Unicode names |
| Salary | DECIMAL(10,2) | Exact financial value |
| Joining Date | DATE | Only date is required |
| Created At | DATETIME2 | Date and time with precision |
| Is Active | BIT | Boolean-like value |
| Employee GUID | UNIQUEIDENTIFIER | Globally unique identifier |
| Profile Document | VARBINARY(MAX) | Binary document content |

**Important:** Data type selection should be based on actual requirements, not just storage size.

---
