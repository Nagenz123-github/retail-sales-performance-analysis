-- Project: Retail Sales Performance Analysis
-- Phase 4: SQL Table Creation
-- Author: Nagendra Kumar Pradhan

USE retail_sales_db;
-- Table verification

SHOW TABLES;

DESCRIBE retail_sales;

SHOW CREATE TABLE retail_sales;

SELECT COUNT(*) AS total_columns
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'retail_sales_db'
AND TABLE_NAME = 'retail_sales';

SELECT
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'retail_sales_db'
AND TABLE_NAME = 'retail_sales';

SELECT COUNT(*) AS total_records
FROM retail_sales;