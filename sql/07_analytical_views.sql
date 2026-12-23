USE retail_sales_db;

-- 5.14.1 Monthly Sales Performance View

CREATE OR REPLACE VIEW vw_monthly_sales AS

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    DATE_FORMAT(order_date, '%Y-%m') AS monthly_period,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM retail_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    DATE_FORMAT(order_date, '%Y-%m');

    -- 5.14.2 Product Performance View

CREATE OR REPLACE VIEW vw_product_performance AS

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(sales) AS total_revenue,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct,
    ROUND(AVG(discount) * 100, 2)
        AS avg_discount_pct
FROM retail_sales
GROUP BY
    product_id,
    product_name,
    category,
    sub_category;

    SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SELECT *
FROM vw_monthly_sales
ORDER BY sales_year, sales_month;

SELECT *
FROM vw_product_performance
ORDER BY total_revenue DESC
LIMIT 10;