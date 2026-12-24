# 01 - SQL Basics

## 1. What is SQL?

**SQL (Structured Query Language)** is a standard programming language used to communicate with relational databases.

It is used to store, retrieve, manipulate, and manage data in a database.

## 2. What is a Database?

A **database** is an organized collection of data that can be easily stored, accessed, managed, and updated.

## 3. What is DBMS?

**DBMS (Database Management System)** is software that allow users to define, create, store, manage, and retrieve data from databases.

Act as a bridge between a user and database. in simple words that is software used to manage databases.

## 4. What is RDBMS?

**RDBMS (Relational Database Management System)** is a type of DBMS software that used to store, organized and manage data in a structured tabulat format usually rows and columns.

Tables can be connected using relationships such as Primary Keys and Foreign Keys.

Examples:
- Microsoft SQL Server
- MySQL
- Oracle
- PostgreSQL

## 5. What is a Table?

A table is a collection of related data organized into rows and columns.

Example:

| EMP_ID | EMP_NAME | SALARY |
|---|---|---:|
| 101 | Rahul | 35000 |
| 102 | Amit | 45000 |
| 103 | Priya | 40000 |

## 6. Basic Database Terminology

| Term | Meaning |
|---|---|
| Database | Collection of organized data |
| Table | Data organized in rows and columns |
| Row | A single record in a table |
| Column | An attribute or field |
| Field | A single data value at a row-column intersection |
| Schema | Logical container for database objects |
| Query | Instruction given to a database |
| NULL | Missing or unknown value |

## 7. What is a SQL Query?

A SQL query is an instruction written in SQL to perform an operation on a database.

Example:

```sql
SELECT EMP_NAME, SALARY
FROM Employee;
```

This query retrieves employee names and salaries.

## 8. Types of Databases

1. Relational Database – Stores data in tables.
2. NoSQL Database – Stores data using document, key-value, graph, or other non-relational models.
3. Distributed Database – Data is stored across multiple connected locations or systems.
4. Cloud Database – Database hosted on cloud infrastructure.

## 9. SQL vs MySQL

| SQL | MySQL |
|---|---|
| SQL is a query language. | MySQL is an RDBMS. |
| Used to communicate with databases. | Used to manage relational databases. |
| It is not database software. | It is database software. |

## 10. Popular SQL Database Systems

- Microsoft SQL Server
- MySQL
- PostgreSQL
- Oracle Database
- SQLite

## 11. Why is SQL Important?

- To retrieve required data from databases.
- To insert, update, and delete records.
- To analyze large amounts of structured data.
- To generate business reports.
- To support Data Analytics and Data Engineering processes.
