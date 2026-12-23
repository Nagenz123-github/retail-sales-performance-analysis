-- Project: Retail Sales Performance Analysis
-- Phase 4: MySQL Database Development
-- Step 4.5: Cleaned CSV Data Import
-- Expected records: 9994
-- Execute import only when the destination table is empty.

USE retail_sales_db;

-- Check existing records before importing

SELECT COUNT(*) AS existing_records
FROM retail_sales;

-- Server-side CSV import

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/retail_sales_cleaned.csv'
INTO TABLE retail_sales
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    row_id,
    order_id,
    order_date,
    ship_date,
    ship_mode,
    customer_id,
    customer_name,
    segment,
    country,
    city,
    state,
    postal_code,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    sales,
    quantity,
    discount,
    profit
);

SHOW WARNINGS;

-- Verify imported records

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    MIN(row_id) AS minimum_row_id,
    MAX(row_id) AS maximum_row_id
FROM retail_sales;

-- Verify previously corrected record

SELECT row_id, order_id, sales, quantity, profit
FROM retail_sales
WHERE row_id = 9994;