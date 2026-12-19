CREATE DATABASE upi_analytics_project;
USE upi_analytics_project;
SELECT DATABASE();

CREATE TABLE upi_transactions (
    Month_Date DATE,
    Month VARCHAR(30),
    Financial_Year VARCHAR(20),
    Banks_Live INT NULL,
    Volume_Mn DECIMAL(15,2),
    Avg_Daily_Volume_Mn DECIMAL(15,4),
    Value_Cr DECIMAL(18,2),
    Avg_Daily_Value_Cr DECIMAL(18,4),
    Data_Status VARCHAR(50),
    Avg_Transaction_Value DECIMAL(15,2)
);
DESCRIBE upi_transactions;

USE upi_analytics;
ALTER TABLE upi_transactions
MODIFY Banks_Live VARCHAR(20) NULL,
MODIFY Avg_Daily_Volume_Mn VARCHAR(30) NULL;

USE upi_analytics;
ALTER TABLE upi_transactions
MODIFY Avg_Daily_Value_Cr VARCHAR(30) NULL;

USE upi_analytics;
ALTER TABLE upi_transactions
MODIFY Data_Status VARCHAR(255) NULL;

USE upi_analytics;
SELECT COUNT(*) AS total_records
FROM upi_transactions;

USE upi_analytics;

TRUNCATE TABLE upi_transactions;
SELECT COUNT(*) AS total_records
FROM upi_transactions;
SELECT COUNT(*) AS total_records
FROM upi_transactions;

SELECT *
FROM upi_transactions
LIMIT 10;

UPDATE upi_transactions
SET Banks_Live = NULL
WHERE TRIM(Banks_Live) = '';

UPDATE upi_transactions
SET Avg_Daily_Volume_Mn = NULL
WHERE TRIM(Avg_Daily_Volume_Mn) = '';

UPDATE upi_transactions
SET Avg_Daily_Value_Cr = NULL
WHERE TRIM(Avg_Daily_Value_Cr) = '';

ALTER TABLE upi_transactions
MODIFY Banks_Live INT NULL,
MODIFY Avg_Daily_Volume_Mn DECIMAL(15,4) NULL,
MODIFY Avg_Daily_Value_Cr DECIMAL(18,4) NULL;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(Banks_Live) AS Banks_Live_Available,
    COUNT(Avg_Daily_Volume_Mn) AS Daily_Volume_Available,
    COUNT(Avg_Daily_Value_Cr) AS Daily_Value_Available
FROM upi_transactions;

SELECT COUNT(*) AS Total_Records
FROM upi_analytics.upi_transactions;

SELECT
    Banks_Live,
    Avg_Daily_Volume_Mn,
    Avg_Daily_Value_Cr
FROM upi_transactions
LIMIT 15;
SELECT * FROM upi_analytics.upi_transactions LIMIT 5;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(Banks_Live) AS Banks_Live_Available,
    COUNT(Avg_Daily_Volume_Mn) AS Daily_Volume_Available,
    COUNT(Avg_Daily_Value_Cr) AS Daily_Value_Available
FROM upi_transactions;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(Banks_Live) AS Banks_Count,
    COUNT(Avg_Daily_Volume_Mn) AS Volume_Count,
    COUNT(Avg_Daily_Value_Cr) AS Value_Count
FROM upi_analytics.upi_transactions;

SELECT DISTINCT Banks_Live
FROM upi_transactions;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(Banks_Live IS NULL) AS Null_Values,
    SUM(Banks_Live = 0) AS Zero_Values,
    SUM(Banks_Live IS NOT NULL AND Banks_Live <> 0) AS Nonzero_Values
FROM upi_transactions;

SELECT Banks_Live
FROM upi_analytics.upi_transactions
LIMIT 10;

SELECT
    Month,
    Financial_Year,
    Banks_Live
FROM upi_transactions
LIMIT 15;

SELECT
    Banks_Live,
    IF(Banks_Live IS NULL, 'NULL', 'NOT NULL') AS Value_Status
FROM upi_analytics.upi_transactions
LIMIT 10;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(TRIM(Banks_Live) = '') AS Empty_Strings,
    SUM(Banks_Live IS NULL) AS Null_Values
FROM upi_transactions;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Banks_Live) AS Banks_Not_Null,
    SUM(Banks_Live IS NULL) AS Banks_Null
FROM upi_analytics.upi_transactions;

SELECT
    SUM(TRIM(Banks_Live) = '') AS Empty_Entries
FROM upi_transactions;

SELECT
    Banks_Live,
    LENGTH(Banks_Live) AS Character_Length,
    HEX(Banks_Live) AS Stored_Value
FROM upi_transactions
LIMIT 10;

SELECT
    Month,
    Financial_Year,
    CONCAT('[', Banks_Live, ']') AS Banks_Check
FROM upi_transactions
LIMIT 10;
SELECT
    Month,
    Financial_Year,
    CONCAT('[', COALESCE(CAST(Banks_Live AS CHAR), 'NULL'), ']') AS Banks_Check
FROM upi_transactions
LIMIT 10;

//Monthly upi Transaction//
