-- ============================================
-- Project: Retail Sales Performance Analysis
-- Author: Nagendra Kumar Pradhan
-- Phase 5: SQL Business Analysis
-- Database: retail_sales_db
-- Dataset: Sample Superstore
-- ============================================

USE retail_sales_db;

-- 5.1 Business Objectives and Analytical Setup

SELECT DATABASE() AS active_database;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date
FROM retail_sales;

-- ============================================
-- 5.2 Executive KPI Analysis
USE retail_sales_db;

-- 5.2.3 Revenue and Profit Analysis


SELECT
    ROUND(SUM(sales), 2)
        AS total_revenue,

    ROUND(SUM(profit), 2)
        AS total_profit,

    SUM(quantity)
        AS total_units_sold,

    ROUND(AVG(sales), 2)
        AS average_line_item_sales,

    ROUND(AVG(profit), 2)
        AS average_line_item_profit,

    ROUND(MAX(sales), 2)
        AS maximum_line_item_sales,

    ROUND(MIN(sales), 2)
        AS minimum_line_item_sales

FROM retail_sales;

USE retail_sales_db;

-- 5.2.4 Order and Customer Analysis

SELECT
    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT customer_id) AS total_customers,

    ROUND(SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2)
        AS average_order_value,

    ROUND(SUM(sales) /
        NULLIF(COUNT(DISTINCT customer_id), 0), 2)
        AS revenue_per_customer,

    ROUND(SUM(profit) /
        NULLIF(COUNT(DISTINCT customer_id), 0), 2)
        AS profit_per_customer,

    ROUND(COUNT(DISTINCT order_id) /
        NULLIF(COUNT(DISTINCT customer_id), 0), 2)
        AS average_orders_per_customer,

    ROUND(SUM(quantity) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2)
        AS average_units_per_order,

    ROUND(COUNT(*) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2)
        AS average_line_items_per_order

FROM retail_sales;

USE retail_sales_db;

-- 5.2.5 Profitability and Efficiency Analysis

SELECT
    ROUND(SUM(profit), 2)
        AS total_profit,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage,

    ROUND(
        SUM(profit) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS profit_per_order,

    ROUND(
        SUM(profit) /
        NULLIF(SUM(quantity), 0), 2
    ) AS profit_per_unit,

    SUM(CASE
        WHEN profit > 0 THEN 1 ELSE 0
    END) AS profitable_records,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_records,

    SUM(CASE
        WHEN profit = 0 THEN 1 ELSE 0
    END) AS break_even_records,

    ROUND(
        SUM(CASE WHEN profit > 0
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS profitable_percentage,

    ROUND(
        SUM(CASE WHEN profit < 0
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS loss_making_percentage,

    ROUND(
        SUM(CASE WHEN profit = 0
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS break_even_percentage

FROM retail_sales;

USE retail_sales_db;

-- 5.2.6.1 Overall Discount Analysis

SELECT
    COUNT(*) AS total_records,

    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,

    ROUND(MIN(discount) * 100, 2)
        AS minimum_discount_percentage,

    ROUND(MAX(discount) * 100, 2)
        AS maximum_discount_percentage,

    COUNT(DISTINCT discount)
        AS unique_discount_levels,

    SUM(CASE
        WHEN discount > 0 THEN 1 ELSE 0
    END) AS discounted_records,

    SUM(CASE
        WHEN discount = 0 THEN 1 ELSE 0
    END) AS non_discounted_records,

    ROUND(
        SUM(CASE WHEN discount > 0
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS discounted_records_percentage

FROM retail_sales;

USE retail_sales_db;

-- 5.2.6.2 Discounted vs Non-discounted Performance

SELECT
    CASE
        WHEN discount = 0 THEN 'Non-Discounted'
        ELSE 'Discounted'
    END AS discount_status,

    COUNT(*) AS total_records,

    COUNT(DISTINCT order_id)
        AS unique_orders,

    ROUND(SUM(sales), 2)
        AS total_sales,

    ROUND(SUM(profit), 2)
        AS total_profit,

    SUM(quantity)
        AS total_quantity,

    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage

FROM retail_sales

GROUP BY discount_status

ORDER BY total_profit DESC;

USE retail_sales_db;

-- 5.2.6.3 Discount Level Analysis

SELECT
    ROUND(discount * 100, 2)
        AS discount_percentage,

    COUNT(*) AS total_records,

    SUM(quantity) AS total_quantity,

    ROUND(SUM(sales), 2)
        AS total_sales,

    ROUND(SUM(profit), 2)
        AS total_profit,

    ROUND(AVG(profit), 2)
        AS average_profit,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_records

FROM retail_sales

GROUP BY discount

ORDER BY discount ASC;

USE retail_sales_db;

-- 5.2.6.4 Discount Band Analysis

WITH discount_analysis AS (

    SELECT
        sales,
        profit,
        quantity,
        discount,

        CASE
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount <= 0.20 THEN 'Low Discount'
            WHEN discount <= 0.40 THEN 'Moderate Discount'
            WHEN discount <= 0.60 THEN 'High Discount'
            ELSE 'Very High Discount'
        END AS discount_band,

        CASE
            WHEN discount = 0 THEN 1
            WHEN discount <= 0.20 THEN 2
            WHEN discount <= 0.40 THEN 3
            WHEN discount <= 0.60 THEN 4
            ELSE 5
        END AS band_order

    FROM retail_sales
)

SELECT
    discount_band,

    COUNT(*) AS total_records,

    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,

    ROUND(SUM(sales), 2)
        AS total_sales,

    ROUND(SUM(profit), 2)
        AS total_profit,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_records,

    ROUND(
        SUM(CASE WHEN profit < 0
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS loss_making_percentage

FROM discount_analysis

GROUP BY discount_band, band_order

ORDER BY band_order;

USE retail_sales_db;

-- 5.2.7.1 Overall Shipping KPI Analysis

SELECT
    COUNT(*) AS total_records,

    COUNT(DISTINCT order_id)
        AS total_orders,

    ROUND(
        AVG(DATEDIFF(ship_date, order_date)), 2
    ) AS average_shipping_days,

    MIN(DATEDIFF(ship_date, order_date))
        AS minimum_shipping_days,

    MAX(DATEDIFF(ship_date, order_date))
        AS maximum_shipping_days,

    SUM(CASE
        WHEN ship_date = order_date
        THEN 1 ELSE 0
    END) AS same_day_shipping_records,

    ROUND(
        SUM(CASE
            WHEN ship_date = order_date
            THEN 1 ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS same_day_shipping_percentage,

    COUNT(DISTINCT ship_mode)
        AS total_shipping_modes

FROM retail_sales;

USE retail_sales_db;

-- 5.2.7.2 Shipping Mode Performance Analysis

SELECT
    ship_mode,

    COUNT(*) AS total_records,

    COUNT(DISTINCT order_id)
        AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM retail_sales), 2
    ) AS record_share_percentage,

    ROUND(
        AVG(DATEDIFF(ship_date, order_date)), 2
    ) AS average_shipping_days,

    MIN(DATEDIFF(ship_date, order_date))
        AS minimum_shipping_days,

    MAX(DATEDIFF(ship_date, order_date))
        AS maximum_shipping_days,

    ROUND(SUM(sales), 2)
        AS total_sales,

    ROUND(SUM(profit), 2)
        AS total_profit,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage

FROM retail_sales

GROUP BY ship_mode

ORDER BY total_records DESC;

USE retail_sales_db;

-- 5.2.7.3 Shipping Duration Distribution

SELECT
    DATEDIFF(ship_date, order_date)
        AS shipping_days,

    COUNT(*) AS total_records,

    COUNT(DISTINCT order_id)
        AS total_orders,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM retail_sales), 2
    ) AS record_percentage,

    ROUND(SUM(sales), 2)
        AS total_sales,

    ROUND(SUM(profit), 2)
        AS total_profit

FROM retail_sales

GROUP BY DATEDIFF(ship_date, order_date)

ORDER BY shipping_days ASC;

USE retail_sales_db;

-- 5.2.7.4 Shipping Efficiency Classification

WITH shipping_analysis AS (

    SELECT
        order_id,
        sales,
        profit,

        DATEDIFF(ship_date, order_date)
            AS shipping_days,

        CASE
            WHEN DATEDIFF(ship_date, order_date) = 0
                THEN 'Same-Day Shipping'

            WHEN DATEDIFF(ship_date, order_date) <= 2
                THEN 'Fast Shipping'

            WHEN DATEDIFF(ship_date, order_date) <= 4
                THEN 'Standard Shipping'

            ELSE 'Extended Shipping'

        END AS shipping_category,

        CASE
            WHEN DATEDIFF(ship_date, order_date) = 0 THEN 1
            WHEN DATEDIFF(ship_date, order_date) <= 2 THEN 2
            WHEN DATEDIFF(ship_date, order_date) <= 4 THEN 3
            ELSE 4
        END AS category_order

    FROM retail_sales
)

SELECT
    shipping_category,

    COUNT(*) AS total_records,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM retail_sales), 2
    ) AS record_percentage,

    ROUND(AVG(shipping_days), 2)
        AS average_shipping_days,

    ROUND(SUM(sales), 2)
        AS total_sales,

    ROUND(SUM(profit), 2)
        AS total_profit,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage

FROM shipping_analysis

GROUP BY shipping_category, category_order

ORDER BY category_order;

USE retail_sales_db;

-- 5.2.7.5 Same Day Shipping Mode Verification

SELECT
    ship_mode,

    COUNT(*) AS total_records,

    SUM(CASE
        WHEN DATEDIFF(ship_date, order_date) = 0
        THEN 1 ELSE 0
    END) AS actual_same_day_records,

    SUM(CASE
        WHEN DATEDIFF(ship_date, order_date) > 0
        THEN 1 ELSE 0
    END) AS later_shipping_records,

    ROUND(
        SUM(CASE
            WHEN DATEDIFF(ship_date, order_date) = 0
            THEN 1 ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS same_day_shipping_rate

FROM retail_sales

GROUP BY ship_mode

ORDER BY total_records DESC;

USE retail_sales_db;

-- 5.2.8.1 Consolidated Executive KPI Report

WITH executive_metrics AS (

    SELECT
        COUNT(*) AS total_records,

        COUNT(DISTINCT order_id)
            AS total_orders,

        COUNT(DISTINCT customer_id)
            AS total_customers,

        COUNT(DISTINCT product_id)
            AS total_products,

        SUM(sales) AS total_revenue,

        SUM(profit) AS total_profit,

        SUM(quantity) AS total_quantity,

        AVG(discount) AS average_discount,

        SUM(CASE
            WHEN profit > 0 THEN 1 ELSE 0
        END) AS profitable_records,

        SUM(CASE
            WHEN profit < 0 THEN 1 ELSE 0
        END) AS loss_making_records,

        SUM(CASE
            WHEN profit = 0 THEN 1 ELSE 0
        END) AS break_even_records,

        SUM(CASE
            WHEN discount > 0 THEN 1 ELSE 0
        END) AS discounted_records,

        AVG(DATEDIFF(ship_date, order_date))
            AS average_shipping_days,

        SUM(CASE
            WHEN ship_date = order_date
            THEN 1 ELSE 0
        END) AS same_day_shipping_records

    FROM retail_sales
)

SELECT
    total_records,

    total_orders,

    total_customers,

    total_products,

    ROUND(total_revenue, 2)
        AS total_revenue,

    ROUND(total_profit, 2)
        AS total_profit,

    total_quantity,

    ROUND(
        total_profit * 100.0 /
        NULLIF(total_revenue, 0), 2
    ) AS profit_margin_percentage,

    ROUND(
        total_revenue /
        NULLIF(total_orders, 0), 2
    ) AS average_order_value,

    ROUND(
        total_revenue /
        NULLIF(total_customers, 0), 2
    ) AS revenue_per_customer,

    ROUND(
        total_profit /
        NULLIF(total_customers, 0), 2
    ) AS profit_per_customer,

    ROUND(
        total_profit /
        NULLIF(total_orders, 0), 2
    ) AS profit_per_order,

    ROUND(
        total_profit /
        NULLIF(total_quantity, 0), 2
    ) AS profit_per_unit,

    ROUND(
        total_orders /
        NULLIF(total_customers, 0), 2
    ) AS average_orders_per_customer,

    ROUND(
        total_quantity /
        NULLIF(total_orders, 0), 2
    ) AS average_units_per_order,

    ROUND(average_discount * 100, 2)
        AS average_discount_percentage,

    profitable_records,

    loss_making_records,

    break_even_records,

    ROUND(
        profitable_records * 100.0 /
        NULLIF(total_records, 0), 2
    ) AS profitable_percentage,

    ROUND(
        loss_making_records * 100.0 /
        NULLIF(total_records, 0), 2
    ) AS loss_making_percentage,

    ROUND(
        discounted_records * 100.0 /
        NULLIF(total_records, 0), 2
    ) AS discounted_percentage,

    ROUND(average_shipping_days, 2)
        AS average_shipping_days,

    same_day_shipping_records,

    ROUND(
        same_day_shipping_records * 100.0 /
        NULLIF(total_records, 0), 2
    ) AS same_day_shipping_percentage

FROM executive_metrics;

USE retail_sales_db;

-- 5.2.8.2 Vertical Executive KPI Report

WITH kpi_base AS (

    SELECT
        COUNT(*) AS total_records,
        COUNT(DISTINCT order_id) AS total_orders,
        COUNT(DISTINCT customer_id) AS total_customers,
        COUNT(DISTINCT product_id) AS total_products,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity,
        AVG(discount) AS average_discount,
        AVG(DATEDIFF(ship_date, order_date))
            AS average_shipping_days,

        SUM(CASE WHEN profit < 0
            THEN 1 ELSE 0 END)
            AS loss_making_records,

        SUM(CASE WHEN ship_date = order_date
            THEN 1 ELSE 0 END)
            AS same_day_records

    FROM retail_sales
)

SELECT
    'Financial' AS kpi_category,
    'Total Revenue' AS kpi_name,
    ROUND(total_revenue, 2) AS kpi_value,
    'USD' AS unit
FROM kpi_base

UNION ALL

SELECT
    'Financial', 'Total Profit',
    ROUND(total_profit, 2), 'USD'
FROM kpi_base

UNION ALL

SELECT
    'Financial', 'Profit Margin',
    ROUND(total_profit * 100.0 /
        NULLIF(total_revenue, 0), 2), '%'
FROM kpi_base

UNION ALL

SELECT
    'Sales', 'Total Orders',
    total_orders, 'Orders'
FROM kpi_base

UNION ALL

SELECT
    'Sales', 'Total Units Sold',
    total_quantity, 'Units'
FROM kpi_base

UNION ALL

SELECT
    'Sales', 'Average Order Value',
    ROUND(total_revenue /
        NULLIF(total_orders, 0), 2), 'USD'
FROM kpi_base

UNION ALL

SELECT
    'Customer', 'Total Customers',
    total_customers, 'Customers'
FROM kpi_base

UNION ALL

SELECT
    'Customer', 'Revenue per Customer',
    ROUND(total_revenue /
        NULLIF(total_customers, 0), 2), 'USD'
FROM kpi_base

UNION ALL

SELECT
    'Customer', 'Orders per Customer',
    ROUND(total_orders /
        NULLIF(total_customers, 0), 2), 'Orders'
FROM kpi_base

UNION ALL

SELECT
    'Product', 'Unique Products',
    total_products, 'Product IDs'
FROM kpi_base

UNION ALL

SELECT
    'Profitability', 'Loss-Making Records',
    loss_making_records, 'Records'
FROM kpi_base

UNION ALL

SELECT
    'Profitability', 'Loss-Making Percentage',
    ROUND(loss_making_records * 100.0 /
        NULLIF(total_records, 0), 2), '%'
FROM kpi_base

UNION ALL

SELECT
    'Discount', 'Average Discount',
    ROUND(average_discount * 100, 2), '%'
FROM kpi_base

UNION ALL

SELECT
    'Shipping', 'Average Shipping Duration',
    ROUND(average_shipping_days, 2), 'Days'
FROM kpi_base

UNION ALL

SELECT
    'Shipping', 'Same-Day Shipping Rate',
    ROUND(same_day_records * 100.0 /
        NULLIF(total_records, 0), 2), '%'
FROM kpi_base;

USE retail_sales_db;

-- 5.2.11 Final Executive KPI Verification

WITH validation AS (

    SELECT
        'Total Records' AS kpi,
        9994 AS expected_value,
        COUNT(*) AS actual_value
    FROM retail_sales

    UNION ALL

    SELECT 'Total Orders', 5009,
        COUNT(DISTINCT order_id)
    FROM retail_sales

    UNION ALL

    SELECT 'Total Customers', 793,
        COUNT(DISTINCT customer_id)
    FROM retail_sales

    UNION ALL

    SELECT 'Unique Products', 1862,
        COUNT(DISTINCT product_id)
    FROM retail_sales

    UNION ALL

    SELECT 'Total Revenue', 2297200.86,
        ROUND(SUM(sales), 2)
    FROM retail_sales

    UNION ALL

    SELECT 'Total Profit', 286397.02,
        ROUND(SUM(profit), 2)
    FROM retail_sales

    UNION ALL

    SELECT 'Total Quantity', 37873,
        SUM(quantity)
    FROM retail_sales

    UNION ALL

    SELECT 'Profit Margin', 12.47,
        ROUND(SUM(profit) * 100.0 /
            NULLIF(SUM(sales), 0), 2)
    FROM retail_sales

    UNION ALL

    SELECT 'Average Order Value', 458.61,
        ROUND(SUM(sales) /
            NULLIF(COUNT(DISTINCT order_id), 0), 2)
    FROM retail_sales

    UNION ALL

    SELECT 'Average Discount', 15.62,
        ROUND(AVG(discount) * 100, 2)
    FROM retail_sales

    UNION ALL

    SELECT 'Profitable Records', 8058,
        SUM(CASE WHEN profit > 0
            THEN 1 ELSE 0 END)
    FROM retail_sales

    UNION ALL

    SELECT 'Loss-Making Records', 1871,
        SUM(CASE WHEN profit < 0
            THEN 1 ELSE 0 END)
    FROM retail_sales

    UNION ALL

    SELECT 'Break-Even Records', 65,
        SUM(CASE WHEN profit = 0
            THEN 1 ELSE 0 END)
    FROM retail_sales

    UNION ALL

    SELECT 'Average Shipping Days', 3.96,
        ROUND(AVG(DATEDIFF(ship_date, order_date)), 2)
    FROM retail_sales

    UNION ALL

    SELECT 'Same-Day Shipping Records', 519,
        SUM(CASE WHEN ship_date = order_date
            THEN 1 ELSE 0 END)
    FROM retail_sales
)

SELECT
    kpi,
    expected_value,
    actual_value,
    ROUND(actual_value - expected_value, 2)
        AS difference,

    CASE
        WHEN actual_value = expected_value
            THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM validation;

USE retail_sales_db;

-- 5.3.3 Annual Sales and Profitability Analysis

SELECT
    YEAR(order_date) AS sales_year,

    COUNT(*) AS total_records,

    COUNT(DISTINCT order_id)
        AS total_orders,

    COUNT(DISTINCT customer_id)
        AS total_customers,

    COUNT(DISTINCT product_id)
        AS unique_products,

    ROUND(SUM(sales), 2)
        AS total_revenue,

    ROUND(SUM(profit), 2)
        AS total_profit,

    SUM(quantity)
        AS total_units_sold,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage,

    ROUND(
        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value,

    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_records,

    ROUND(
        SUM(CASE WHEN profit < 0
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS loss_making_percentage

FROM retail_sales

GROUP BY YEAR(order_date)

ORDER BY sales_year ASC;

USE retail_sales_db;

-- 5.3.4 Monthly Sales and Profitability Analysis

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    MONTHNAME(order_date) AS month_name,
    DATE_FORMAT(order_date, '%Y-%m') AS monthly_period,

    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS unique_products,

    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_units_sold,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage,

    ROUND(
        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value,

    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_records,

    ROUND(
        SUM(CASE WHEN profit < 0
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS loss_making_percentage

FROM retail_sales

GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    MONTHNAME(order_date),
    DATE_FORMAT(order_date, '%Y-%m')

ORDER BY
    sales_year ASC,
    sales_month ASC;

    USE retail_sales_db;

-- 5.3.4.1 Monthly Financial Reconciliation

WITH monthly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        MONTH(order_date) AS sales_month,
        COUNT(*) AS total_records,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity,
        SUM(CASE
            WHEN profit < 0 THEN 1 ELSE 0
        END) AS loss_making_records

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        MONTH(order_date)
)

SELECT
    COUNT(*) AS total_months,
    SUM(total_records) AS total_records,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(SUM(total_profit), 2) AS total_profit,
    SUM(total_quantity) AS total_quantity,
    SUM(loss_making_records) AS loss_making_records

FROM monthly_summary;

USE retail_sales_db;

-- 5.3.5 Quarterly Performance Analysis

SELECT
    YEAR(order_date) AS sales_year,
    QUARTER(order_date) AS sales_quarter,

    CONCAT(
        YEAR(order_date), '-Q',
        QUARTER(order_date)
    ) AS quarterly_period,

    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS unique_products,

    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_units_sold,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage,

    ROUND(
        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value,

    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_records,

    ROUND(
        SUM(CASE
            WHEN profit < 0 THEN 1 ELSE 0
        END) * 100.0 /
        NULLIF(COUNT(*), 0), 2
    ) AS loss_making_percentage

FROM retail_sales

GROUP BY
    YEAR(order_date),
    QUARTER(order_date),
    CONCAT(
        YEAR(order_date), '-Q',
        QUARTER(order_date)
    )

ORDER BY
    sales_year ASC,
    sales_quarter ASC;

    USE retail_sales_db;

-- 5.3.5.1 Quarterly Financial Reconciliation

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        COUNT(*) AS total_records,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity,

        SUM(CASE
            WHEN profit < 0 THEN 1 ELSE 0
        END) AS loss_making_records

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
)

SELECT
    COUNT(*) AS total_quarters,
    SUM(total_records) AS total_records,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(SUM(total_profit), 2) AS total_profit,
    SUM(total_quantity) AS total_quantity,
    SUM(loss_making_records) AS loss_making_records

FROM quarterly_summary;

USE retail_sales_db;

-- 5.3.6 Monthly Seasonality Analysis

SELECT
    MONTH(order_date) AS month_number,

    MONTHNAME(order_date) AS month_name,

    COUNT(DISTINCT YEAR(order_date))
        AS years_observed,

    COUNT(*) AS total_records,

    COUNT(DISTINCT order_id)
        AS total_orders,

    COUNT(DISTINCT customer_id)
        AS total_customers,

    ROUND(SUM(sales), 2)
        AS total_revenue,

    ROUND(SUM(profit), 2)
        AS total_profit,

    SUM(quantity)
        AS total_units_sold,

    ROUND(
        SUM(sales) /
        NULLIF(COUNT(DISTINCT YEAR(order_date)), 0),
        2
    ) AS average_monthly_revenue,

    ROUND(
        SUM(profit) /
        NULLIF(COUNT(DISTINCT YEAR(order_date)), 0),
        2
    ) AS average_monthly_profit,

    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_percentage,

    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_records

FROM retail_sales

GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)

ORDER BY month_number ASC;

USE retail_sales_db;

-- 5.3.6.1 Seasonal Sales Index Analysis

WITH monthly_sales AS (
    SELECT
        YEAR(order_date) AS sales_year,
        MONTH(order_date) AS month_number,
        MONTHNAME(order_date) AS month_name,
        SUM(sales) AS monthly_revenue
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        MONTH(order_date),
        MONTHNAME(order_date)
),

seasonal_summary AS (
    SELECT
        month_number,
        month_name,
        COUNT(*) AS years_observed,
        AVG(monthly_revenue) AS average_monthly_revenue
    FROM monthly_sales
    GROUP BY month_number, month_name
),

overall_average AS (
    SELECT
        AVG(monthly_revenue) AS baseline_revenue
    FROM monthly_sales
)

SELECT
    s.month_number,
    s.month_name,
    s.years_observed,

    ROUND(s.average_monthly_revenue, 2)
        AS average_monthly_revenue,

    ROUND(o.baseline_revenue, 2)
        AS overall_monthly_average,

    ROUND(
        s.average_monthly_revenue * 100.0 /
        NULLIF(o.baseline_revenue, 0), 2
    ) AS seasonal_sales_index,

    ROUND(
        (s.average_monthly_revenue - o.baseline_revenue)
        * 100.0 / NULLIF(o.baseline_revenue, 0), 2
    ) AS deviation_percentage,

    CASE
        WHEN s.average_monthly_revenue > o.baseline_revenue
            THEN 'Above Average'
        WHEN s.average_monthly_revenue < o.baseline_revenue
            THEN 'Below Average'
        ELSE 'Average'
    END AS seasonal_classification

FROM seasonal_summary s
CROSS JOIN overall_average o

ORDER BY s.month_number;

USE retail_sales_db;

-- 5.3.6.2 Seasonal Financial Reconciliation

WITH seasonal_summary AS (
    SELECT
        MONTH(order_date) AS month_number,
        COUNT(*) AS total_records,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity,
        SUM(CASE
            WHEN profit < 0 THEN 1 ELSE 0
        END) AS loss_making_records
    FROM retail_sales
    GROUP BY MONTH(order_date)
)

SELECT
    COUNT(*) AS total_calendar_months,
    SUM(total_records) AS total_records,
    ROUND(SUM(total_revenue), 2) AS total_revenue,
    ROUND(SUM(total_profit), 2) AS total_profit,
    SUM(total_quantity) AS total_quantity,
    SUM(loss_making_records) AS loss_making_records

FROM seasonal_summary;

USE retail_sales_db;

-- 5.3.7.1 Annual Performance Ranking

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(profit) * 100.0 /
            NULLIF(SUM(sales), 0)
            AS profit_margin
    FROM retail_sales
    GROUP BY YEAR(order_date)
)

SELECT
    sales_year,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(profit_margin, 2)
        AS profit_margin_percentage,

    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank,

    DENSE_RANK() OVER (
        ORDER BY total_profit DESC
    ) AS profit_rank,

    DENSE_RANK() OVER (
        ORDER BY profit_margin DESC
    ) AS margin_rank

FROM annual_summary

ORDER BY revenue_rank, sales_year;

USE retail_sales_db;

-- 5.3.7.2 Quarterly Performance Ranking

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(profit) * 100.0 /
            NULLIF(SUM(sales), 0)
            AS profit_margin
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
)

SELECT
    CONCAT(sales_year, '-Q', sales_quarter)
        AS quarterly_period,

    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(profit_margin, 2)
        AS profit_margin_percentage,

    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank,

    DENSE_RANK() OVER (
        ORDER BY total_profit DESC
    ) AS profit_rank,

    DENSE_RANK() OVER (
        ORDER BY profit_margin DESC
    ) AS margin_rank

FROM quarterly_summary

ORDER BY revenue_rank, sales_year, sales_quarter;

USE retail_sales_db;

-- 5.3.7.3 Monthly Performance Ranking

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(profit) * 100.0 /
            NULLIF(SUM(sales), 0)
            AS profit_margin
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)

SELECT
    monthly_period,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(profit_margin, 2)
        AS profit_margin_percentage,

    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank,

    DENSE_RANK() OVER (
        ORDER BY total_profit DESC
    ) AS profit_rank,

    DENSE_RANK() OVER (
        ORDER BY profit_margin DESC
    ) AS margin_rank

FROM monthly_summary

ORDER BY revenue_rank, monthly_period;

USE retail_sales_db;

-- 5.3.7.4 Best and Worst Performing Periods

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

period_summary AS (
    SELECT
        'Annual' AS period_type,
        CAST(sales_year AS CHAR) AS reporting_period,
        total_revenue,
        total_profit
    FROM annual_summary

    UNION ALL

    SELECT
        'Quarterly',
        CONCAT(sales_year, '-Q', sales_quarter),
        total_revenue,
        total_profit
    FROM quarterly_summary

    UNION ALL

    SELECT
        'Monthly',
        monthly_period,
        total_revenue,
        total_profit
    FROM monthly_summary
),

ranked_periods AS (
    SELECT
        period_type,
        reporting_period,
        total_revenue,
        total_profit,

        total_profit * 100.0 /
            NULLIF(total_revenue, 0)
            AS profit_margin,

        DENSE_RANK() OVER (
            PARTITION BY period_type
            ORDER BY total_revenue DESC
        ) AS highest_revenue_rank,

        DENSE_RANK() OVER (
            PARTITION BY period_type
            ORDER BY total_revenue ASC
        ) AS lowest_revenue_rank,

        DENSE_RANK() OVER (
            PARTITION BY period_type
            ORDER BY total_profit DESC
        ) AS highest_profit_rank,

        DENSE_RANK() OVER (
            PARTITION BY period_type
            ORDER BY total_profit ASC
        ) AS lowest_profit_rank

    FROM period_summary
),

best_worst AS (
    SELECT
        period_type,
        'Highest Revenue' AS performance_type,
        reporting_period,
        total_revenue,
        total_profit,
        profit_margin
    FROM ranked_periods
    WHERE highest_revenue_rank = 1

    UNION ALL

    SELECT
        period_type,
        'Lowest Revenue',
        reporting_period,
        total_revenue,
        total_profit,
        profit_margin
    FROM ranked_periods
    WHERE lowest_revenue_rank = 1

    UNION ALL

    SELECT
        period_type,
        'Highest Profit',
        reporting_period,
        total_revenue,
        total_profit,
        profit_margin
    FROM ranked_periods
    WHERE highest_profit_rank = 1

    UNION ALL

    SELECT
        period_type,
        'Lowest Profit',
        reporting_period,
        total_revenue,
        total_profit,
        profit_margin
    FROM ranked_periods
    WHERE lowest_profit_rank = 1
)

SELECT
    period_type,
    performance_type,
    reporting_period,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(profit_margin, 2)
        AS profit_margin_percentage

FROM best_worst

ORDER BY
    FIELD(period_type,
        'Annual', 'Quarterly', 'Monthly'),
    FIELD(performance_type,
        'Highest Revenue', 'Lowest Revenue',
        'Highest Profit', 'Lowest Profit'),
    reporting_period;

    USE retail_sales_db;

-- 5.3.8.1 Annual Contribution Analysis

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity
    FROM retail_sales
    GROUP BY YEAR(order_date)
)

SELECT
    sales_year,

    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    total_quantity,

    ROUND(
        total_revenue * 100.0 /
        NULLIF(SUM(total_revenue) OVER (), 0),
        2
    ) AS revenue_contribution_percentage,

    ROUND(
        total_profit * 100.0 /
        NULLIF(SUM(total_profit) OVER (), 0),
        2
    ) AS profit_contribution_percentage,

    ROUND(
        total_quantity * 100.0 /
        NULLIF(SUM(total_quantity) OVER (), 0),
        2
    ) AS quantity_contribution_percentage,

    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY sales_year
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_revenue,

    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY sales_year
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) * 100.0 /
        NULLIF(SUM(total_revenue) OVER (), 0),
        2
    ) AS cumulative_revenue_percentage

FROM annual_summary

ORDER BY sales_year;
USE retail_sales_db;

-- 5.3.8.2 Monthly Contribution Analysis

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)

SELECT
    monthly_period,

    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(total_profit, 2) AS total_profit,
    total_quantity,

    ROUND(
        total_revenue * 100.0 /
        NULLIF(SUM(total_revenue) OVER (), 0),
        2
    ) AS revenue_contribution_percentage,

    ROUND(
        total_profit * 100.0 /
        NULLIF(SUM(total_profit) OVER (), 0),
        2
    ) AS profit_contribution_percentage,

    ROUND(
        total_quantity * 100.0 /
        NULLIF(SUM(total_quantity) OVER (), 0),
        2
    ) AS quantity_contribution_percentage,

    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY monthly_period
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_revenue,

    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY monthly_period
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) * 100.0 /
        NULLIF(SUM(total_revenue) OVER (), 0),
        2
    ) AS cumulative_revenue_percentage

FROM monthly_summary

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.3.8.3 Contribution Percentage Verification

WITH period_summary AS (
    SELECT
        'Annual' AS period_type,
        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_quantity
    FROM retail_sales
    GROUP BY YEAR(order_date)

    UNION ALL

    SELECT
        'Monthly',
        SUM(sales),
        SUM(profit),
        SUM(quantity)
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

contribution AS (
    SELECT
        period_type,

        total_revenue * 100.0 /
        NULLIF(
            SUM(total_revenue) OVER (
                PARTITION BY period_type
            ), 0
        ) AS revenue_share,

        total_profit * 100.0 /
        NULLIF(
            SUM(total_profit) OVER (
                PARTITION BY period_type
            ), 0
        ) AS profit_share,

        total_quantity * 100.0 /
        NULLIF(
            SUM(total_quantity) OVER (
                PARTITION BY period_type
            ), 0
        ) AS quantity_share

    FROM period_summary
)

SELECT
    period_type,
    COUNT(*) AS total_periods,

    ROUND(SUM(revenue_share), 2)
        AS revenue_contribution,

    ROUND(SUM(profit_share), 2)
        AS profit_contribution,

    ROUND(SUM(quantity_share), 2)
        AS quantity_contribution,

    CASE
        WHEN ROUND(SUM(revenue_share), 2) = 100
         AND ROUND(SUM(profit_share), 2) = 100
         AND ROUND(SUM(quantity_share), 2) = 100
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM contribution

GROUP BY period_type

ORDER BY period_type;

USE retail_sales_db;

-- 5.3.9 Business Insights Summary

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        MONTH(order_date) AS month_number,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM retail_sales
    GROUP BY
        DATE_FORMAT(order_date, '%Y-%m'),
        MONTH(order_date)
),

seasonal_summary AS (
    SELECT
        month_number,
        AVG(revenue) AS average_revenue
    FROM monthly_summary
    GROUP BY month_number
)

SELECT
    'Highest Revenue Year' AS insight,
    CAST(sales_year AS CHAR) AS reporting_period,
    ROUND(revenue, 2) AS metric_value,
    'USD' AS unit
FROM (
    SELECT *
    FROM annual_summary
    ORDER BY revenue DESC, sales_year
    LIMIT 1
) a

UNION ALL

SELECT
    'Lowest Revenue Year',
    CAST(sales_year AS CHAR),
    ROUND(revenue, 2),
    'USD'
FROM (
    SELECT *
    FROM annual_summary
    ORDER BY revenue ASC, sales_year
    LIMIT 1
) b

UNION ALL

SELECT
    'Highest Revenue Quarter',
    CONCAT(sales_year, '-Q', sales_quarter),
    ROUND(revenue, 2),
    'USD'
FROM (
    SELECT *
    FROM quarterly_summary
    ORDER BY revenue DESC, sales_year, sales_quarter
    LIMIT 1
) c

UNION ALL

SELECT
    'Lowest Revenue Quarter',
    CONCAT(sales_year, '-Q', sales_quarter),
    ROUND(revenue, 2),
    'USD'
FROM (
    SELECT *
    FROM quarterly_summary
    ORDER BY revenue ASC, sales_year, sales_quarter
    LIMIT 1
) d

UNION ALL

SELECT
    'Highest Revenue Month',
    monthly_period,
    ROUND(revenue, 2),
    'USD'
FROM (
    SELECT *
    FROM monthly_summary
    ORDER BY revenue DESC, monthly_period
    LIMIT 1
) e

UNION ALL

SELECT
    'Lowest Revenue Month',
    monthly_period,
    ROUND(revenue, 2),
    'USD'
FROM (
    SELECT *
    FROM monthly_summary
    ORDER BY revenue ASC, monthly_period
    LIMIT 1
) f

UNION ALL

SELECT
    'Highest Profit Month',
    monthly_period,
    ROUND(profit, 2),
    'USD'
FROM (
    SELECT *
    FROM monthly_summary
    ORDER BY profit DESC, monthly_period
    LIMIT 1
) g

UNION ALL

SELECT
    'Lowest Profit Month',
    monthly_period,
    ROUND(profit, 2),
    'USD'
FROM (
    SELECT *
    FROM monthly_summary
    ORDER BY profit ASC, monthly_period
    LIMIT 1
) h

UNION ALL

SELECT
    'Peak Seasonal Month',
    MONTHNAME(
        STR_TO_DATE(
            CONCAT('2017-', month_number, '-01'),
            '%Y-%m-%d'
        )
    ),
    ROUND(average_revenue, 2),
    'USD'
FROM (
    SELECT *
    FROM seasonal_summary
    ORDER BY average_revenue DESC, month_number
    LIMIT 1
) i

UNION ALL

SELECT
    'Lowest Seasonal Month',
    MONTHNAME(
        STR_TO_DATE(
            CONCAT('2017-', month_number, '-01'),
            '%Y-%m-%d'
        )
    ),
    ROUND(average_revenue, 2),
    'USD'
FROM (
    SELECT *
    FROM seasonal_summary
    ORDER BY average_revenue ASC, month_number
    LIMIT 1
) j

UNION ALL

SELECT
    'Average Monthly Revenue',
    '2014-2017',
    ROUND(AVG(revenue), 2),
    'USD'
FROM monthly_summary

UNION ALL

SELECT
    'Loss-Making Months',
    '2014-2017',
    COUNT(*),
    'Months'
FROM monthly_summary
WHERE profit < 0;

USE retail_sales_db;

-- 5.3.11 Final Sales Trend Analysis Verification

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        COUNT(*) AS total_records,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        SUM(quantity) AS quantity
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        MONTH(order_date) AS month_number,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        SUM(quantity) AS quantity
    FROM retail_sales
    GROUP BY
        DATE_FORMAT(order_date, '%Y-%m'),
        MONTH(order_date)
),

seasonal_summary AS (
    SELECT
        month_number,
        AVG(revenue) AS average_revenue
    FROM monthly_summary
    GROUP BY month_number
),

validation AS (

    SELECT
        1 AS check_id,
        'Annual Reporting Periods' AS validation_check,
        4 AS expected_value,
        COUNT(*) AS actual_value
    FROM annual_summary

    UNION ALL

    SELECT 2, 'Quarterly Reporting Periods',
        16, COUNT(*)
    FROM quarterly_summary

    UNION ALL

    SELECT 3, 'Monthly Reporting Periods',
        48, COUNT(*)
    FROM monthly_summary

    UNION ALL

    SELECT 4, 'Seasonal Months',
        12, COUNT(*)
    FROM seasonal_summary

    UNION ALL

    SELECT 5, 'Total Transaction Records',
        9994, SUM(total_records)
    FROM annual_summary

    UNION ALL

    SELECT 6, 'Annual Revenue Reconciliation',
        2297200.86, ROUND(SUM(revenue), 2)
    FROM annual_summary

    UNION ALL

    SELECT 7, 'Quarterly Revenue Reconciliation',
        2297200.86, ROUND(SUM(revenue), 2)
    FROM quarterly_summary

    UNION ALL

    SELECT 8, 'Monthly Revenue Reconciliation',
        2297200.86, ROUND(SUM(revenue), 2)
    FROM monthly_summary

    UNION ALL

    SELECT 9, 'Annual Profit Reconciliation',
        286397.02, ROUND(SUM(profit), 2)
    FROM annual_summary

    UNION ALL

    SELECT 10, 'Quarterly Profit Reconciliation',
        286397.02, ROUND(SUM(profit), 2)
    FROM quarterly_summary

    UNION ALL

    SELECT 11, 'Monthly Profit Reconciliation',
        286397.02, ROUND(SUM(profit), 2)
    FROM monthly_summary

    UNION ALL

    SELECT 12, 'Total Quantity Reconciliation',
        37873, SUM(quantity)
    FROM monthly_summary

    UNION ALL

    SELECT 13, 'Highest Revenue Year',
        2017, sales_year
    FROM (
        SELECT sales_year
        FROM annual_summary
        ORDER BY revenue DESC, sales_year
        LIMIT 1
    ) a

    UNION ALL

    SELECT 14, 'Lowest Revenue Year',
        2015, sales_year
    FROM (
        SELECT sales_year
        FROM annual_summary
        ORDER BY revenue ASC, sales_year
        LIMIT 1
    ) b

    UNION ALL

    SELECT 15, 'Highest Revenue Month',
        201711,
        CAST(REPLACE(monthly_period, '-', '')
            AS UNSIGNED)
    FROM (
        SELECT monthly_period
        FROM monthly_summary
        ORDER BY revenue DESC, monthly_period
        LIMIT 1
    ) c

    UNION ALL

    SELECT 16, 'Lowest Revenue Month',
        201402,
        CAST(REPLACE(monthly_period, '-', '')
            AS UNSIGNED)
    FROM (
        SELECT monthly_period
        FROM monthly_summary
        ORDER BY revenue ASC, monthly_period
        LIMIT 1
    ) d

    UNION ALL

    SELECT 17, 'Peak Seasonal Month',
        11, month_number
    FROM (
        SELECT month_number
        FROM seasonal_summary
        ORDER BY average_revenue DESC, month_number
        LIMIT 1
    ) e

    UNION ALL

    SELECT 18, 'Lowest Seasonal Month',
        2, month_number
    FROM (
        SELECT month_number
        FROM seasonal_summary
        ORDER BY average_revenue ASC, month_number
        LIMIT 1
    ) f

    UNION ALL

    SELECT 19, 'Loss-Making Months',
        2, COUNT(*)
    FROM monthly_summary
    WHERE profit < 0

    UNION ALL

    SELECT 20, 'Average Monthly Revenue',
        47858.35, ROUND(AVG(revenue), 2)
    FROM monthly_summary
)

SELECT
    check_id,
    validation_check,
    expected_value,
    actual_value,

    ROUND(actual_value - expected_value, 4)
        AS difference,

    CASE
        WHEN actual_value = expected_value
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM validation

ORDER BY check_id;

USE retail_sales_db;

-- 5.5.1 Category Performance Analysis

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    ROUND(AVG(discount) * 100, 2)
        AS avg_discount_pct
FROM retail_sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 5.5.2 Subcategory Performance Analysis

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    CASE
        WHEN SUM(profit) > 0 THEN 'Profitable'
        WHEN SUM(profit) < 0 THEN 'Loss Making'
        ELSE 'Break Even'
    END AS performance_status
FROM retail_sales
GROUP BY category, sub_category
ORDER BY total_profit DESC;

USE retail_sales_db;

-- 5.6.1 Top 10 Profitable Products

SELECT
    product_id,
    product_name,
    category,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM retail_sales
GROUP BY product_id, product_name, category
ORDER BY total_profit DESC, product_id
LIMIT 10;

-- 5.6.2 Top 10 Loss-Making Products

SELECT
    product_id,
    product_name,
    category,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount) * 100, 2)
        AS avg_discount_pct
FROM retail_sales
GROUP BY product_id, product_name, category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC, product_id
LIMIT 10;

USE retail_sales_db;

-- 5.7 Regional Performance Analysis

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    ROUND(
        SUM(sales) * 100.0 /
        NULLIF((SELECT SUM(sales) FROM retail_sales), 0),
        2
    ) AS revenue_contribution_pct
FROM retail_sales
GROUP BY region
ORDER BY total_revenue DESC;

USE retail_sales_db;

-- 5.8 Customer Segment Analysis

SELECT
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    ROUND(
        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value,
    ROUND(
        SUM(sales) /
        NULLIF(COUNT(DISTINCT customer_id), 0), 2
    ) AS revenue_per_customer
FROM retail_sales
GROUP BY segment
ORDER BY total_revenue DESC;

USE retail_sales_db;

-- 5.9 Customer Performance Analysis

SELECT
    customer_id,
    MAX(customer_name) AS customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    DENSE_RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS customer_rank
FROM retail_sales
GROUP BY customer_id
ORDER BY customer_rank, customer_id
LIMIT 10;

USE retail_sales_db;

-- 5.10 Discount and Profitability Analysis

WITH discount_analysis AS (
    SELECT
        sales,
        profit,
        discount,
        CASE
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount <= 0.10 THEN 'Low Discount'
            WHEN discount <= 0.30 THEN 'Medium Discount'
            WHEN discount <= 0.50 THEN 'High Discount'
            ELSE 'Very High Discount'
        END AS discount_level
    FROM retail_sales
)

SELECT
    discount_level,
    COUNT(*) AS total_records,
    ROUND(AVG(discount) * 100, 2) AS avg_discount_pct,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
        AS loss_making_records,
    ROUND(
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS loss_rate_pct
FROM discount_analysis
GROUP BY discount_level
ORDER BY AVG(discount);

USE retail_sales_db;

-- 5.11 Loss-Making Product Analysis

WITH product_summary AS (
    SELECT
        category,
        sub_category,
        product_id,
        SUM(sales) AS revenue,
        SUM(profit) AS net_profit
    FROM retail_sales
    GROUP BY category, sub_category, product_id
)

SELECT
    category,
    sub_category,
    COUNT(*) AS loss_making_products,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(ABS(SUM(net_profit)), 2) AS total_loss,
    ROUND(
        ABS(SUM(net_profit)) * 100.0 /
        NULLIF(SUM(revenue), 0), 2
    ) AS loss_margin_pct
FROM product_summary
WHERE net_profit < 0
GROUP BY category, sub_category
ORDER BY total_loss DESC;

USE retail_sales_db;

-- 5.12 Shipping Performance Analysis

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(DATEDIFF(ship_date, order_date)), 2)
        AS avg_shipping_days,
    MIN(DATEDIFF(ship_date, order_date))
        AS min_shipping_days,
    MAX(DATEDIFF(ship_date, order_date))
        AS max_shipping_days,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM retail_sales
GROUP BY ship_mode
ORDER BY avg_shipping_days;

USE retail_sales_db;

-- 5.16 Final Business Analysis Verification

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS total_products,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM retail_sales;