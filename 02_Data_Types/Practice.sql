/*
=========================================================
SQL LEARNING LAB
Topic       : SQL Server Data Types
Database    : Microsoft SQL Server
=========================================================
*/

-- =====================================================
-- 1. NUMERIC DATA TYPES
-- =====================================================

CREATE TABLE NumericDemo
(
    TinyValue TINYINT,
    SmallValue SMALLINT,
    IntValue INT,
    BigValue BIGINT,
    DecimalValue DECIMAL(10,2),
    NumericValue NUMERIC(8,2),
    FloatValue FLOAT,
    RealValue REAL
);

INSERT INTO NumericDemo
VALUES
(100, 30000, 100000, 9000000000,
 45000.75, 25000.50, 123.456789, 123.45);

SELECT * FROM NumericDemo;


-- Check storage size
SELECT
    DATALENGTH(TinyValue) AS TinyInt_Bytes,
    DATALENGTH(SmallValue) AS SmallInt_Bytes,
    DATALENGTH(IntValue) AS Int_Bytes,
    DATALENGTH(BigValue) AS BigInt_Bytes
FROM NumericDemo;


-- =====================================================
-- 2. CHARACTER STRING DATA TYPES
-- =====================================================

CREATE TABLE StringDemo
(
    FixedName CHAR(20),
    VariableName VARCHAR(50),
    LargeText VARCHAR(MAX)
);

INSERT INTO StringDemo
VALUES
('Rahul', 'Amit Sharma', 'SQL Server Data Types Practice');

SELECT * FROM StringDemo;


-- CHAR vs VARCHAR storage comparison
SELECT
    FixedName,
    VariableName,
    LEN(FixedName) AS Fixed_LEN,
    DATALENGTH(FixedName) AS Fixed_Bytes,
    LEN(VariableName) AS Variable_LEN,
    DATALENGTH(VariableName) AS Variable_Bytes
FROM StringDemo;


-- =====================================================
-- 3. UNICODE STRING DATA TYPES
-- =====================================================

CREATE TABLE UnicodeDemo
(
    FixedUnicode NCHAR(20),
    VariableUnicode NVARCHAR(100),
    LargeUnicode NVARCHAR(MAX)
);

INSERT INTO UnicodeDemo
VALUES
(N'Rahul', N'Kiran Kadam', N'Unicode text: नमस्कार');

SELECT * FROM UnicodeDemo;


-- NCHAR vs NVARCHAR storage comparison
SELECT
    FixedUnicode,
    VariableUnicode,
    DATALENGTH(FixedUnicode) AS NCHAR_Bytes,
    DATALENGTH(VariableUnicode) AS NVARCHAR_Bytes
FROM UnicodeDemo;


-- =====================================================
-- 4. DATE AND TIME DATA TYPES
-- =====================================================

CREATE TABLE DateTimeDemo
(
    JoiningDate DATE,
    LoginTime TIME,
    CreatedAt DATETIME,
    UpdatedAt DATETIME2(7),
    SmallDate SMALLDATETIME,
    TimeWithOffset DATETIMEOFFSET
);

INSERT INTO DateTimeDemo
VALUES
(
    '2026-12-25',
    '10:30:45',
    '2026-12-25 10:30:45',
    '2026-12-25 10:30:45.1234567',
    '2026-12-25 10:30:00',
    '2026-12-25 10:30:45 +05:30'
);

SELECT * FROM DateTimeDemo;


-- Current date and time examples
SELECT
    GETDATE() AS CurrentDateTime,
    SYSDATETIME() AS HighPrecisionDateTime,
    GETUTCDATE() AS CurrentUTCDateTime,
    SYSDATETIMEOFFSET() AS CurrentDateTimeWithOffset;


-- =====================================================
-- 5. BINARY DATA TYPES
-- =====================================================

CREATE TABLE BinaryDemo
(
    FixedBinary BINARY(5),
    VariableBinary VARBINARY(20),
    LargeBinary VARBINARY(MAX)
);

INSERT INTO BinaryDemo
VALUES
(0x414243, 0x41424344, 0x4142434445);

SELECT * FROM BinaryDemo;


-- Check binary storage
SELECT
    DATALENGTH(FixedBinary) AS Binary_Bytes,
    DATALENGTH(VariableBinary) AS VarBinary_Bytes,
    DATALENGTH(LargeBinary) AS MaxBinary_Bytes
FROM BinaryDemo;


-- =====================================================
-- 6. CHECK COLUMN DATA TYPES
-- =====================================================

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Employee';


-- =====================================================
-- 7. PRACTICAL REAL-WORLD EXERCISE
-- =====================================================

CREATE TABLE #EmployeeData
(
    EMP_ID INT,
    EMP_NAME NVARCHAR(100),
    EMAIL VARCHAR(255),
    SALARY DECIMAL(10,2),
    JOINING_DATE DATE,
    IS_ACTIVE BIT,
    EMP_GUID UNIQUEIDENTIFIER,
    CREATED_AT DATETIME2(7)
);

INSERT INTO #EmployeeData
VALUES
(101, N'Rahul', 'rahul@gmail.com', 35000.50,
 '2025-01-10', 1, NEWID(), SYSDATETIME()),

(102, N'Amit', 'amit@gmail.com', 45000.75,
 '2025-02-15', 1, NEWID(), SYSDATETIME()),

(103, N'Priya', 'priya@gmail.com', 40000.00,
 '2025-03-20', 0, NEWID(), SYSDATETIME());


-- Display all employee records
SELECT * FROM #EmployeeData;


-- =====================================================
-- END OF SQL DATA TYPES PRACTICE
-- =====================================================
