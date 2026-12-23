-- Project: Retail Sales Performance Analysis
-- Phase 4: Database Creation
-- Author: Nagendra Kumar Pradhan

CREATE DATABASE IF NOT EXISTS retail_sales_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE retail_sales_db;

SELECT DATABASE() AS active_database;

SELECT
    SCHEMA_NAME,
    DEFAULT_CHARACTER_SET_NAME,
    DEFAULT_COLLATION_NAME
FROM information_schema.SCHEMATA
WHERE SCHEMA_NAME = 'retail_sales_db';