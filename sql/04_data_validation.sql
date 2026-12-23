4.6.3 Dataset Structure Verification
USE retail_sales_db;

SELECT DATABASE() AS active_database;

SHOW TABLES;
SELECT
    COUNT(*) AS total_columns
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'retail_sales_db'
AND TABLE_NAME = 'retail_sales';
SELECT
    ORDINAL_POSITION AS column_position,
    COLUMN_NAME AS column_name,
    COLUMN_TYPE AS data_type,
    IS_NULLABLE AS nullable,
    COLUMN_KEY AS column_key
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'retail_sales_db'
AND TABLE_NAME = 'retail_sales'
ORDER BY ORDINAL_POSITION;
SELECT *
FROM retail_sales
ORDER BY row_id
LIMIT 10;

-- 4.6.5 Duplicate Record Verification

USE retail_sales_db;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    COUNT(*) - COUNT(DISTINCT row_id) AS duplicate_row_ids
FROM retail_sales;
SELECT
    COUNT(*) AS duplicate_groups,
    COALESCE(SUM(record_count - 1), 0)
        AS potential_duplicate_records
FROM (
    SELECT COUNT(*) AS record_count
    FROM retail_sales
    GROUP BY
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
    HAVING COUNT(*) > 1
) AS duplicate_check;
SELECT
    COUNT(*) AS total_line_items,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales;

-- 4.6.6 Numerical Data Validation
USE retail_sales_db;

SELECT
    MIN(sales) AS minimum_sales,
    MAX(sales) AS maximum_sales,
    ROUND(AVG(sales), 4) AS average_sales,

    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,
    ROUND(AVG(quantity), 4) AS average_quantity,

    MIN(discount) AS minimum_discount,
    MAX(discount) AS maximum_discount,
    ROUND(AVG(discount), 4) AS average_discount,

    MIN(profit) AS minimum_profit,
    MAX(profit) AS maximum_profit,
    ROUND(AVG(profit), 4) AS average_profit

FROM retail_sales;
SELECT
    COUNT(*) AS total_records,

    SUM(CASE
        WHEN row_id IS NULL OR row_id <= 0
        THEN 1 ELSE 0
    END) AS invalid_row_ids,

    SUM(CASE
        WHEN sales IS NULL OR sales < 0
        THEN 1 ELSE 0
    END) AS invalid_sales,

    SUM(CASE
        WHEN quantity IS NULL OR quantity <= 0
        OR quantity <> FLOOR(quantity)
        THEN 1 ELSE 0
    END) AS invalid_quantity,

    SUM(CASE
        WHEN discount IS NULL
        OR discount < 0 OR discount > 1
        THEN 1 ELSE 0
    END) AS invalid_discount,

    SUM(CASE
        WHEN profit IS NULL
        THEN 1 ELSE 0
    END) AS invalid_profit

FROM retail_sales;
SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN profit > 0
        THEN 1 ELSE 0 END) AS profitable_records,

    SUM(CASE WHEN profit < 0
        THEN 1 ELSE 0 END) AS loss_making_records,

    SUM(CASE WHEN profit = 0
        THEN 1 ELSE 0 END) AS break_even_records

FROM retail_sales;

-- 4.6.7 Date and Logical Validation
USE retail_sales_db;

SELECT
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date,
    MIN(ship_date) AS earliest_ship_date,
    MAX(ship_date) AS latest_ship_date,
    COUNT(DISTINCT YEAR(order_date)) AS total_order_years
FROM retail_sales;
SELECT
    COUNT(*) AS total_records,

    SUM(CASE
        WHEN order_date IS NULL
        THEN 1 ELSE 0
    END) AS missing_order_dates,

    SUM(CASE
        WHEN ship_date IS NULL
        THEN 1 ELSE 0
    END) AS missing_ship_dates,

    SUM(CASE
        WHEN ship_date < order_date
        THEN 1 ELSE 0
    END) AS invalid_shipping_dates,

    SUM(CASE
        WHEN DATEDIFF(ship_date, order_date) < 0
        THEN 1 ELSE 0
    END) AS negative_shipping_days

FROM retail_sales;
SELECT
    MIN(DATEDIFF(ship_date, order_date))
        AS minimum_shipping_days,

    MAX(DATEDIFF(ship_date, order_date))
        AS maximum_shipping_days,

    ROUND(AVG(DATEDIFF(ship_date, order_date)), 2)
        AS average_shipping_days,

    SUM(CASE
        WHEN ship_date = order_date
        THEN 1 ELSE 0
    END) AS same_day_shipping_records

FROM retail_sales;
SELECT
    YEAR(order_date) AS order_year,
    COUNT(*) AS total_records
FROM retail_sales
GROUP BY YEAR(order_date)
ORDER BY order_year;

-- 4.6.8 Categorical Data Verification
USE retail_sales_db;

SELECT
    COUNT(DISTINCT ship_mode) AS total_ship_modes,
    COUNT(DISTINCT segment) AS total_segments,
    COUNT(DISTINCT country) AS total_countries,
    COUNT(DISTINCT city) AS total_cities,
    COUNT(DISTINCT state) AS total_states,
    COUNT(DISTINCT region) AS total_regions,
    COUNT(DISTINCT category) AS total_categories,
    COUNT(DISTINCT sub_category) AS total_sub_categories,
    COUNT(DISTINCT product_id) AS total_products,
    COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;
SELECT
    category,
    COUNT(*) AS total_records
FROM retail_sales
GROUP BY category
ORDER BY total_records DESC;
SELECT
    category,
    sub_category,
    COUNT(*) AS total_records
FROM retail_sales
GROUP BY category, sub_category
ORDER BY category, sub_category;
SELECT
    segment,
    COUNT(*) AS total_records
FROM retail_sales
GROUP BY segment
ORDER BY total_records DESC;
SELECT
    region,
    COUNT(*) AS total_records
FROM retail_sales
GROUP BY region
ORDER BY total_records DESC;
SELECT
    ship_mode,
    COUNT(*) AS total_records
FROM retail_sales
GROUP BY ship_mode
ORDER BY total_records DESC;
SELECT
    COUNT(*) AS total_records,

    SUM(CASE
        WHEN category NOT IN (
            'Furniture',
            'Office Supplies',
            'Technology'
        )
        THEN 1 ELSE 0
    END) AS invalid_categories,

    SUM(CASE
        WHEN segment NOT IN (
            'Consumer',
            'Corporate',
            'Home Office'
        )
        THEN 1 ELSE 0
    END) AS invalid_segments,

    SUM(CASE
        WHEN region NOT IN (
            'Central',
            'East',
            'South',
            'West'
        )
        THEN 1 ELSE 0
    END) AS invalid_regions,

    SUM(CASE
        WHEN ship_mode NOT IN (
            'Standard Class',
            'Second Class',
            'First Class',
            'Same Day'
        )
        THEN 1 ELSE 0
    END) AS invalid_ship_modes,

    SUM(CASE
        WHEN country <> 'United States'
        THEN 1 ELSE 0
    END) AS invalid_countries

FROM retail_sales;
SELECT
    sub_category,
    COUNT(DISTINCT category) AS category_count
FROM retail_sales
GROUP BY sub_category
HAVING COUNT(DISTINCT category) > 1;

-- 4.6.9 Financial Data Reconciliation
USE retail_sales_db;

SELECT
    COUNT(*) AS total_records,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(sales), 4) AS total_sales,

    ROUND(SUM(profit), 4) AS total_profit,

    SUM(quantity) AS total_quantity,

    ROUND(SUM(discount), 4) AS total_discount,

    ROUND(AVG(discount), 6) AS average_discount,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0),
        4
    ) AS profit_margin_percentage

FROM retail_sales;
USE retail_sales_db;

SELECT
    ROUND(SUM(discount) / COUNT(*), 6)
        AS calculated_average_discount,

    ROUND(AVG(discount), 6)
        AS actual_average_discount,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0),
        4
    ) AS profit_margin_percentage

FROM retail_sales;

-- 4.6.10 Final SQL Data Quality Report
USE retail_sales_db;

WITH validation AS (

    SELECT
        1 AS check_id,
        'Total Records' AS validation_check,
        9994 AS expected_value,
        COUNT(*) AS actual_value
    FROM retail_sales

    UNION ALL

    SELECT
        2, 'Unique Row IDs', 9994,
        COUNT(DISTINCT row_id)
    FROM retail_sales

    UNION ALL

    SELECT
        3, 'Duplicate Row IDs', 0,
        COUNT(*) - COUNT(DISTINCT row_id)
    FROM retail_sales

    UNION ALL

    SELECT
        4, 'Unique Orders', 5009,
        COUNT(DISTINCT order_id)
    FROM retail_sales

    UNION ALL

    SELECT
        5, 'Unique Customers', 793,
        COUNT(DISTINCT customer_id)
    FROM retail_sales

    UNION ALL

    SELECT
        6, 'Invalid Row IDs', 0,
        COUNT(*)
    FROM retail_sales
    WHERE row_id IS NULL OR row_id <= 0

    UNION ALL

    SELECT
        7, 'Invalid Sales', 0,
        COUNT(*)
    FROM retail_sales
    WHERE sales IS NULL OR sales < 0

    UNION ALL

    SELECT
        8, 'Invalid Quantity', 0,
        COUNT(*)
    FROM retail_sales
    WHERE quantity IS NULL OR quantity <= 0

    UNION ALL

    SELECT
        9, 'Invalid Discount', 0,
        COUNT(*)
    FROM retail_sales
    WHERE discount IS NULL
       OR discount < 0
       OR discount > 1

    UNION ALL

    SELECT
        10, 'Missing Profit', 0,
        COUNT(*)
    FROM retail_sales
    WHERE profit IS NULL

    UNION ALL

    SELECT
        11, 'Invalid Shipping Dates', 0,
        COUNT(*)
    FROM retail_sales
    WHERE order_date IS NULL
       OR ship_date IS NULL
       OR ship_date < order_date

    UNION ALL

    SELECT
        12, 'Product Categories', 3,
        COUNT(DISTINCT category)
    FROM retail_sales

    UNION ALL

    SELECT
        13, 'Product Subcategories', 17,
        COUNT(DISTINCT sub_category)
    FROM retail_sales

    UNION ALL

    SELECT
        14, 'Customer Segments', 3,
        COUNT(DISTINCT segment)
    FROM retail_sales

    UNION ALL

    SELECT
        15, 'Geographical Regions', 4,
        COUNT(DISTINCT region)
    FROM retail_sales

    UNION ALL

    SELECT
        16, 'Shipping Modes', 4,
        COUNT(DISTINCT ship_mode)
    FROM retail_sales

    UNION ALL

    SELECT
        17, 'Total Quantity', 37873,
        SUM(quantity)
    FROM retail_sales

    UNION ALL

    SELECT
        18, 'Total Sales', 2297200.8603,
        ROUND(SUM(sales), 4)
    FROM retail_sales

    UNION ALL

    SELECT
        19, 'Total Profit', 286397.0217,
        ROUND(SUM(profit), 4)
    FROM retail_sales

    UNION ALL

    SELECT
        20, 'Total Discount Rate Sum', 1561.09,
        ROUND(SUM(discount), 4)
    FROM retail_sales

)

SELECT
    check_id,
    validation_check,
    expected_value,
    actual_value,
    actual_value - expected_value AS difference,

    CASE
        WHEN actual_value = expected_value
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM validation
ORDER BY check_id;
