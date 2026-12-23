-- ==================================================
-- Project: Retail Sales Performance Analysis
-- Author: Nagendra Kumar Pradhan
-- Phase 5: Advanced SQL Business Analysis
-- Database: retail_sales_db
-- Dataset: Sample Superstore
-- ==================================================

USE retail_sales_db;

-- ==================================================
-- 5.4 Year-over-Year and Month-over-Month Growth
-- ==================================================

-- 5.4.1 Business Objectives
-- Analyse historical revenue and profitability growth.
-- Compare annual, quarterly and monthly performance.
-- Identify business growth and declining periods.

-- 5.4.2 Analytical Setup

SELECT DATABASE() AS active_database;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT YEAR(order_date)) AS total_years,
    COUNT(DISTINCT DATE_FORMAT(order_date, '%Y-%m'))
        AS total_months,
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date
FROM retail_sales;

USE retail_sales_db;

-- 5.4.3.1 Basic Annual LAG Function

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_revenue
    FROM retail_sales
    GROUP BY YEAR(order_date)
)

SELECT
    sales_year,

    ROUND(total_revenue, 2)
        AS current_year_revenue,

    ROUND(
        LAG(total_revenue, 1) OVER (
            ORDER BY sales_year
        ), 2
    ) AS previous_year_revenue

FROM annual_summary

ORDER BY sales_year;

USE retail_sales_db;

-- 5.4.3.2 Basic Monthly LAG Function

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS total_revenue,
        SUM(profit) AS total_profit

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)

SELECT
    monthly_period,

    ROUND(total_revenue, 2)
        AS current_month_revenue,

    ROUND(
        LAG(total_revenue, 1) OVER (
            ORDER BY monthly_period
        ), 2
    ) AS previous_month_revenue,

    ROUND(total_profit, 2)
        AS current_month_profit,

    ROUND(
        LAG(total_profit, 1) OVER (
            ORDER BY monthly_period
        ), 2
    ) AS previous_month_profit

FROM monthly_summary

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.3.3 Multiple LAG Offsets

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS total_revenue
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)

SELECT
    monthly_period,

    ROUND(total_revenue, 2)
        AS current_revenue,

    ROUND(
        LAG(total_revenue, 1) OVER (
            ORDER BY monthly_period
        ), 2
    ) AS revenue_1_month_ago,

    ROUND(
        LAG(total_revenue, 3) OVER (
            ORDER BY monthly_period
        ), 2
    ) AS revenue_3_months_ago,

    ROUND(
        LAG(total_revenue, 12) OVER (
            ORDER BY monthly_period
        ), 2
    ) AS revenue_12_months_ago

FROM monthly_summary

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.3.4 LAG Function Verification

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS total_revenue
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

lag_summary AS (
    SELECT
        monthly_period,

        LAG(total_revenue, 1) OVER (
            ORDER BY monthly_period
        ) AS lag_1,

        LAG(total_revenue, 3) OVER (
            ORDER BY monthly_period
        ) AS lag_3,

        LAG(total_revenue, 12) OVER (
            ORDER BY monthly_period
        ) AS lag_12

    FROM monthly_summary
)

SELECT
    COUNT(*) AS total_months,

    COUNT(*) - COUNT(lag_1)
        AS lag_1_null_records,

    COUNT(*) - COUNT(lag_3)
        AS lag_3_null_records,

    COUNT(*) - COUNT(lag_12)
        AS lag_12_null_records,

    COUNT(lag_1) AS lag_1_valid_records,
    COUNT(lag_3) AS lag_3_valid_records,
    COUNT(lag_12) AS lag_12_valid_records,

    CASE
        WHEN COUNT(*) = 48
         AND COUNT(lag_1) = 47
         AND COUNT(lag_3) = 45
         AND COUNT(lag_12) = 36
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM lag_summary;

USE retail_sales_db;

-- 5.4.4.1 Annual YoY Revenue Growth Analysis

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_revenue
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

annual_comparison AS (
    SELECT
        sales_year,
        total_revenue,

        LAG(total_revenue, 1) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue

    FROM annual_summary
)

SELECT
    sales_year,

    ROUND(total_revenue, 2)
        AS current_year_revenue,

    ROUND(previous_year_revenue, 2)
        AS previous_year_revenue,

    ROUND(
        total_revenue - previous_year_revenue,
        2
    ) AS absolute_revenue_change,

    ROUND(
        (total_revenue - previous_year_revenue)
        * 100.0 /
        NULLIF(previous_year_revenue, 0),
        2
    ) AS yoy_revenue_growth_percentage,

    CASE
        WHEN previous_year_revenue IS NULL
            THEN 'No Previous Data'

        WHEN previous_year_revenue = 0
            THEN 'Undefined Growth'

        WHEN total_revenue > previous_year_revenue
            THEN 'Growth'

        WHEN total_revenue < previous_year_revenue
            THEN 'Decline'

        ELSE 'No Change'

    END AS growth_status

FROM annual_comparison

ORDER BY sales_year;

USE retail_sales_db;

-- 5.4.4.2 Annual Revenue Growth Ranking

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_revenue
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

annual_comparison AS (
    SELECT
        sales_year,
        total_revenue,

        LAG(total_revenue) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue

    FROM annual_summary
),

growth_summary AS (
    SELECT
        sales_year,
        total_revenue,
        previous_year_revenue,

        total_revenue - previous_year_revenue
            AS revenue_change,

        (total_revenue - previous_year_revenue)
        * 100.0 /
        NULLIF(previous_year_revenue, 0)
            AS growth_percentage

    FROM annual_comparison

    WHERE previous_year_revenue > 0
)

SELECT
    sales_year,

    ROUND(total_revenue, 2)
        AS total_revenue,

    ROUND(revenue_change, 2)
        AS absolute_revenue_change,

    ROUND(growth_percentage, 2)
        AS yoy_growth_percentage,

    DENSE_RANK() OVER (
        ORDER BY growth_percentage DESC
    ) AS growth_rank

FROM growth_summary

ORDER BY growth_rank, sales_year;

USE retail_sales_db;

-- 5.4.4.3 Annual YoY Revenue Growth Verification

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS total_revenue
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

annual_comparison AS (
    SELECT
        sales_year,
        total_revenue,

        LAG(total_revenue) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue

    FROM annual_summary
),

growth_summary AS (
    SELECT
        sales_year,
        total_revenue,
        previous_year_revenue,

        total_revenue - previous_year_revenue
            AS revenue_change,

        (total_revenue - previous_year_revenue)
        * 100.0 /
        NULLIF(previous_year_revenue, 0)
            AS growth_percentage

    FROM annual_comparison
)

SELECT
    COUNT(*) AS total_years,

    COUNT(growth_percentage)
        AS comparable_years,

    COUNT(*) - COUNT(growth_percentage)
        AS unavailable_comparisons,

    SUM(CASE
        WHEN growth_percentage > 0 THEN 1
        ELSE 0
    END) AS growth_years,

    SUM(CASE
        WHEN growth_percentage < 0 THEN 1
        ELSE 0
    END) AS decline_years,

    SUM(CASE
        WHEN growth_percentage = 0 THEN 1
        ELSE 0
    END) AS unchanged_years,

    ROUND(MAX(growth_percentage), 2)
        AS highest_growth_percentage,

    ROUND(MIN(growth_percentage), 2)
        AS lowest_growth_percentage,

    ROUND(SUM(revenue_change), 2)
        AS net_revenue_change,

    CASE
        WHEN COUNT(*) = 4
         AND COUNT(growth_percentage) = 3
         AND SUM(CASE
             WHEN growth_percentage > 0
             THEN 1 ELSE 0 END) = 2
         AND SUM(CASE
             WHEN growth_percentage < 0
             THEN 1 ELSE 0 END) = 1
         AND ROUND(MAX(growth_percentage), 2) = 29.47
         AND ROUND(MIN(growth_percentage), 2) = -2.83
         AND ROUND(SUM(revenue_change), 2) = (
             SELECT ROUND(
                 MAX(CASE WHEN sales_year = 2017
                     THEN total_revenue END)
                 -
                 MAX(CASE WHEN sales_year = 2014
                     THEN total_revenue END),
                 2
             )
             FROM annual_summary
         )
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM growth_summary;

USE retail_sales_db;

-- 5.4.5.1 Annual YoY Profit Growth Analysis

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
),

annual_comparison AS (
    SELECT
        sales_year,
        total_revenue,
        total_profit,
        profit_margin,

        LAG(total_profit) OVER (
            ORDER BY sales_year
        ) AS previous_year_profit,

        LAG(profit_margin) OVER (
            ORDER BY sales_year
        ) AS previous_profit_margin

    FROM annual_summary
)

SELECT
    sales_year,

    ROUND(total_revenue, 2)
        AS total_revenue,

    ROUND(total_profit, 2)
        AS current_year_profit,

    ROUND(previous_year_profit, 2)
        AS previous_year_profit,

    ROUND(
        total_profit - previous_year_profit,
        2
    ) AS absolute_profit_change,

    CASE
        WHEN previous_year_profit > 0
        THEN ROUND(
            (total_profit - previous_year_profit)
            * 100.0 / previous_year_profit,
            2
        )
        ELSE NULL
    END AS yoy_profit_growth_percentage,

    ROUND(profit_margin, 2)
        AS current_profit_margin,

    ROUND(previous_profit_margin, 2)
        AS previous_profit_margin,

    ROUND(
        profit_margin - previous_profit_margin,
        2
    ) AS profit_margin_change_pp,

    CASE
        WHEN previous_year_profit IS NULL
            THEN 'No Previous Data'

        WHEN total_profit > previous_year_profit
            THEN 'Profit Improved'

        WHEN total_profit < previous_year_profit
            THEN 'Profit Declined'

        ELSE 'No Change'

    END AS profit_growth_status

FROM annual_comparison

ORDER BY sales_year;

USE retail_sales_db;

-- 5.4.5.2 Annual Operational Growth Analysis

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,

        COUNT(DISTINCT order_id)
            AS total_orders,

        COUNT(DISTINCT customer_id)
            AS total_customers,

        SUM(quantity)
            AS total_quantity,

        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0)
            AS average_order_value

    FROM retail_sales

    GROUP BY YEAR(order_date)
),

annual_comparison AS (
    SELECT
        *,

        LAG(total_orders) OVER (
            ORDER BY sales_year
        ) AS previous_orders,

        LAG(total_customers) OVER (
            ORDER BY sales_year
        ) AS previous_customers,

        LAG(total_quantity) OVER (
            ORDER BY sales_year
        ) AS previous_quantity,

        LAG(average_order_value) OVER (
            ORDER BY sales_year
        ) AS previous_aov

    FROM annual_summary
)

SELECT
    sales_year,

    total_orders,
    previous_orders,

    ROUND(
        (total_orders - previous_orders)
        * 100.0 /
        NULLIF(previous_orders, 0),
        2
    ) AS yoy_order_growth_percentage,

    total_customers,
    previous_customers,

    ROUND(
        (total_customers - previous_customers)
        * 100.0 /
        NULLIF(previous_customers, 0),
        2
    ) AS yoy_customer_growth_percentage,

    total_quantity,
    previous_quantity,

    ROUND(
        (total_quantity - previous_quantity)
        * 100.0 /
        NULLIF(previous_quantity, 0),
        2
    ) AS yoy_quantity_growth_percentage,

    ROUND(average_order_value, 2)
        AS average_order_value,

    ROUND(previous_aov, 2)
        AS previous_average_order_value,

    ROUND(
        (average_order_value - previous_aov)
        * 100.0 /
        NULLIF(previous_aov, 0),
        2
    ) AS yoy_aov_growth_percentage

FROM annual_comparison

ORDER BY sales_year;

USE retail_sales_db;

-- 5.4.5.3 Consolidated Annual Growth Report

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        COUNT(DISTINCT order_id)
            AS orders,

        COUNT(DISTINCT customer_id)
            AS customers,

        SUM(quantity) AS quantity,

        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0)
            AS aov,

        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0)
            AS margin

    FROM retail_sales

    GROUP BY YEAR(order_date)
),

annual_comparison AS (
    SELECT
        *,

        LAG(revenue) OVER w AS prev_revenue,
        LAG(profit) OVER w AS prev_profit,
        LAG(orders) OVER w AS prev_orders,
        LAG(customers) OVER w AS prev_customers,
        LAG(quantity) OVER w AS prev_quantity,
        LAG(aov) OVER w AS prev_aov,
        LAG(margin) OVER w AS prev_margin

    FROM annual_summary

    WINDOW w AS (ORDER BY sales_year)
)

SELECT
    sales_year,

    ROUND(
        (revenue - prev_revenue) * 100.0 /
        NULLIF(prev_revenue, 0), 2
    ) AS revenue_growth_pct,

    CASE
        WHEN prev_profit > 0
        THEN ROUND(
            (profit - prev_profit) * 100.0 /
            prev_profit, 2
        )
        ELSE NULL
    END AS profit_growth_pct,

    ROUND(
        (orders - prev_orders) * 100.0 /
        NULLIF(prev_orders, 0), 2
    ) AS order_growth_pct,

    ROUND(
        (customers - prev_customers) * 100.0 /
        NULLIF(prev_customers, 0), 2
    ) AS customer_growth_pct,

    ROUND(
        (quantity - prev_quantity) * 100.0 /
        NULLIF(prev_quantity, 0), 2
    ) AS quantity_growth_pct,

    ROUND(
        (aov - prev_aov) * 100.0 /
        NULLIF(prev_aov, 0), 2
    ) AS aov_growth_pct,

    ROUND(margin - prev_margin, 2)
        AS margin_change_pp

FROM annual_comparison

ORDER BY sales_year;

USE retail_sales_db;

-- 5.4.5.4 Annual Operational Growth Verification

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,

        COUNT(*) AS total_records,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        SUM(quantity) AS quantity,

        COUNT(DISTINCT order_id) AS orders,
        COUNT(DISTINCT customer_id) AS customers

    FROM retail_sales

    GROUP BY YEAR(order_date)
),

annual_comparison AS (
    SELECT
        *,

        LAG(profit) OVER w AS prev_profit,
        LAG(orders) OVER w AS prev_orders,
        LAG(customers) OVER w AS prev_customers,
        LAG(quantity) OVER w AS prev_quantity

    FROM annual_summary

    WINDOW w AS (ORDER BY sales_year)
)

SELECT
    COUNT(*) AS total_years,

    SUM(total_records) AS total_records,

    ROUND(SUM(revenue), 2)
        AS reconciled_revenue,

    ROUND(SUM(profit), 2)
        AS reconciled_profit,

    SUM(quantity)
        AS reconciled_quantity,

    COUNT(prev_profit)
        AS comparable_profit_years,

    COUNT(prev_orders)
        AS comparable_order_years,

    COUNT(prev_customers)
        AS comparable_customer_years,

    COUNT(prev_quantity)
        AS comparable_quantity_years,

    SUM(CASE
        WHEN profit > prev_profit THEN 1
        ELSE 0
    END) AS profit_growth_years,

    CASE
        WHEN COUNT(*) = 4
         AND SUM(total_records) = 9994
         AND ROUND(SUM(revenue), 2) = 2297200.86
         AND ROUND(SUM(profit), 2) = 286397.02
         AND SUM(quantity) = 37873
         AND COUNT(prev_profit) = 3
         AND COUNT(prev_orders) = 3
         AND COUNT(prev_customers) = 3
         AND COUNT(prev_quantity) = 3
         AND SUM(CASE
             WHEN profit > prev_profit THEN 1
             ELSE 0 END) = 3
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM annual_comparison;

USE retail_sales_db;

-- 5.4.6.1 Monthly MoM Revenue Growth Analysis

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        monthly_period,
        revenue,

        LAG(revenue) OVER (
            ORDER BY monthly_period
        ) AS previous_revenue

    FROM monthly_summary
)

SELECT
    monthly_period,

    ROUND(revenue, 2)
        AS current_month_revenue,

    ROUND(previous_revenue, 2)
        AS previous_month_revenue,

    ROUND(revenue - previous_revenue, 2)
        AS absolute_revenue_change,

    ROUND(
        (revenue - previous_revenue)
        * 100.0 /
        NULLIF(previous_revenue, 0),
        2
    ) AS mom_revenue_growth_pct,

    CASE
        WHEN previous_revenue IS NULL
            THEN 'No Previous Data'

        WHEN previous_revenue = 0
            THEN 'Undefined Growth'

        WHEN revenue > previous_revenue
            THEN 'Growth'

        WHEN revenue < previous_revenue
            THEN 'Decline'

        ELSE 'No Change'

    END AS growth_status

FROM monthly_comparison

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.6.2 Monthly MoM Profit and Margin Analysis

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0)
            AS profit_margin

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        *,

        LAG(profit) OVER w
            AS previous_profit,

        LAG(profit_margin) OVER w
            AS previous_margin

    FROM monthly_summary

    WINDOW w AS (ORDER BY monthly_period)
)

SELECT
    monthly_period,

    ROUND(revenue, 2)
        AS monthly_revenue,

    ROUND(profit, 2)
        AS current_month_profit,

    ROUND(previous_profit, 2)
        AS previous_month_profit,

    ROUND(profit - previous_profit, 2)
        AS absolute_profit_change,

    CASE
        WHEN previous_profit > 0
        THEN ROUND(
            (profit - previous_profit)
            * 100.0 / previous_profit,
            2
        )
        ELSE NULL
    END AS mom_profit_growth_pct,

    ROUND(profit_margin, 2)
        AS current_profit_margin,

    ROUND(previous_margin, 2)
        AS previous_profit_margin,

    ROUND(profit_margin - previous_margin, 2)
        AS margin_change_pp,

    CASE
        WHEN previous_profit IS NULL
            THEN 'No Previous Data'

        WHEN previous_profit < 0 AND profit > 0
            THEN 'Loss to Profit'

        WHEN previous_profit > 0 AND profit < 0
            THEN 'Profit to Loss'

        WHEN profit > previous_profit
            THEN 'Profit Improved'

        WHEN profit < previous_profit
            THEN 'Profit Declined'

        ELSE 'No Change'

    END AS profit_status

FROM monthly_comparison

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.6.3 Consolidated Monthly MoM Growth Report

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        COUNT(DISTINCT order_id)
            AS orders,

        COUNT(DISTINCT customer_id)
            AS customers,

        SUM(quantity) AS quantity,

        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0)
            AS aov,

        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0)
            AS margin

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        *,

        LAG(revenue) OVER w AS prev_revenue,
        LAG(profit) OVER w AS prev_profit,
        LAG(orders) OVER w AS prev_orders,
        LAG(customers) OVER w AS prev_customers,
        LAG(quantity) OVER w AS prev_quantity,
        LAG(aov) OVER w AS prev_aov,
        LAG(margin) OVER w AS prev_margin

    FROM monthly_summary

    WINDOW w AS (ORDER BY monthly_period)
)

SELECT
    monthly_period,

    ROUND(
        (revenue - prev_revenue) * 100.0 /
        NULLIF(prev_revenue, 0), 2
    ) AS revenue_growth_pct,

    CASE
        WHEN prev_profit > 0
        THEN ROUND(
            (profit - prev_profit)
            * 100.0 / prev_profit, 2
        )
        ELSE NULL
    END AS profit_growth_pct,

    ROUND(
        (orders - prev_orders) * 100.0 /
        NULLIF(prev_orders, 0), 2
    ) AS order_growth_pct,

    ROUND(
        (customers - prev_customers) * 100.0 /
        NULLIF(prev_customers, 0), 2
    ) AS customer_growth_pct,

    ROUND(
        (quantity - prev_quantity) * 100.0 /
        NULLIF(prev_quantity, 0), 2
    ) AS quantity_growth_pct,

    ROUND(
        (aov - prev_aov) * 100.0 /
        NULLIF(prev_aov, 0), 2
    ) AS aov_growth_pct,

    ROUND(margin - prev_margin, 2)
        AS margin_change_pp

FROM monthly_comparison

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.6.4 Monthly Revenue Growth Ranking

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        monthly_period,
        revenue,

        LAG(revenue) OVER (
            ORDER BY monthly_period
        ) AS previous_revenue

    FROM monthly_summary
),

growth_summary AS (
    SELECT
        monthly_period,
        revenue,
        previous_revenue,

        revenue - previous_revenue
            AS revenue_change,

        (revenue - previous_revenue)
        * 100.0 /
        NULLIF(previous_revenue, 0)
            AS growth_percentage

    FROM monthly_comparison

    WHERE previous_revenue > 0
),

ranked_growth AS (
    SELECT
        *,

        DENSE_RANK() OVER (
            ORDER BY growth_percentage DESC
        ) AS highest_growth_rank,

        DENSE_RANK() OVER (
            ORDER BY growth_percentage ASC
        ) AS lowest_growth_rank

    FROM growth_summary
)

SELECT
    monthly_period,

    ROUND(revenue, 2)
        AS current_revenue,

    ROUND(previous_revenue, 2)
        AS previous_revenue,

    ROUND(revenue_change, 2)
        AS absolute_revenue_change,

    ROUND(growth_percentage, 2)
        AS mom_growth_percentage,

    highest_growth_rank,
    lowest_growth_rank,

    CASE
        WHEN highest_growth_rank <= 5
            THEN 'Top 5 Growth'

        WHEN lowest_growth_rank <= 5
            THEN 'Bottom 5 Growth'
    END AS performance_group

FROM ranked_growth

WHERE highest_growth_rank <= 5
   OR lowest_growth_rank <= 5

ORDER BY highest_growth_rank;

USE retail_sales_db;

-- 5.4.6.5 Monthly MoM Growth Verification

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        COUNT(*) AS total_records,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        SUM(quantity) AS quantity,

        COUNT(DISTINCT order_id) AS orders,
        COUNT(DISTINCT customer_id) AS customers

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        *,

        LAG(revenue) OVER w AS prev_revenue,
        LAG(profit) OVER w AS prev_profit,
        LAG(orders) OVER w AS prev_orders,
        LAG(customers) OVER w AS prev_customers,
        LAG(quantity) OVER w AS prev_quantity

    FROM monthly_summary

    WINDOW w AS (ORDER BY monthly_period)
)

SELECT
    COUNT(*) AS total_months,

    TIMESTAMPDIFF(
        MONTH,
        STR_TO_DATE(
            CONCAT(MIN(monthly_period), '-01'),
            '%Y-%m-%d'
        ),
        STR_TO_DATE(
            CONCAT(MAX(monthly_period), '-01'),
            '%Y-%m-%d'
        )
    ) + 1 AS calendar_months,

    SUM(total_records) AS total_records,

    ROUND(SUM(revenue), 2)
        AS reconciled_revenue,

    ROUND(SUM(profit), 2)
        AS reconciled_profit,

    SUM(quantity) AS reconciled_quantity,

    COUNT(prev_revenue)
        AS comparable_revenue_months,

    COUNT(prev_profit)
        AS comparable_profit_months,

    COUNT(prev_orders)
        AS comparable_order_months,

    COUNT(prev_customers)
        AS comparable_customer_months,

    COUNT(prev_quantity)
        AS comparable_quantity_months,

    SUM(CASE
        WHEN profit < 0 THEN 1 ELSE 0
    END) AS loss_making_months,

    SUM(CASE
        WHEN revenue > prev_revenue
        THEN 1 ELSE 0
    END) AS revenue_growth_months,

    SUM(CASE
        WHEN revenue < prev_revenue
        THEN 1 ELSE 0
    END) AS revenue_decline_months,

    SUM(CASE
        WHEN revenue = prev_revenue
        THEN 1 ELSE 0
    END) AS unchanged_months,

    CASE
        WHEN COUNT(*) = 48

         AND TIMESTAMPDIFF(
             MONTH,
             STR_TO_DATE(
                 CONCAT(MIN(monthly_period), '-01'),
                 '%Y-%m-%d'
             ),
             STR_TO_DATE(
                 CONCAT(MAX(monthly_period), '-01'),
                 '%Y-%m-%d'
             )
         ) + 1 = 48

         AND SUM(total_records) = 9994
         AND ROUND(SUM(revenue), 2) = 2297200.86
         AND ROUND(SUM(profit), 2) = 286397.02
         AND SUM(quantity) = 37873

         AND COUNT(prev_revenue) = 47
         AND COUNT(prev_profit) = 47
         AND COUNT(prev_orders) = 47
         AND COUNT(prev_customers) = 47
         AND COUNT(prev_quantity) = 47

         AND SUM(CASE
             WHEN profit < 0 THEN 1 ELSE 0
         END) = 2

         AND SUM(CASE
             WHEN revenue > prev_revenue
               OR revenue < prev_revenue
               OR revenue = prev_revenue
             THEN 1 ELSE 0
         END) = 47

        THEN 'PASS'
        ELSE 'FAIL'

    END AS validation_status

FROM monthly_comparison;

USE retail_sales_db;

-- 5.4.7.1 Monthly YoY Revenue Growth Analysis

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        monthly_period,
        revenue,

        LAG(revenue, 12) OVER (
            ORDER BY monthly_period
        ) AS previous_year_revenue

    FROM monthly_summary
)

SELECT
    monthly_period,

    ROUND(revenue, 2)
        AS current_month_revenue,

    ROUND(previous_year_revenue, 2)
        AS previous_year_revenue,

    ROUND(
        revenue - previous_year_revenue,
        2
    ) AS absolute_revenue_change,

    ROUND(
        (revenue - previous_year_revenue)
        * 100.0 /
        NULLIF(previous_year_revenue, 0),
        2
    ) AS yoy_revenue_growth_pct,

    CASE
        WHEN previous_year_revenue IS NULL
            THEN 'No Previous Data'

        WHEN previous_year_revenue = 0
            THEN 'Undefined Growth'

        WHEN revenue > previous_year_revenue
            THEN 'Growth'

        WHEN revenue < previous_year_revenue
            THEN 'Decline'

        ELSE 'No Change'

    END AS growth_status

FROM monthly_comparison

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.7.2 Monthly YoY Profit and Margin Analysis

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0)
            AS profit_margin

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        *,

        LAG(profit, 12) OVER w
            AS previous_profit,

        LAG(profit_margin, 12) OVER w
            AS previous_margin

    FROM monthly_summary

    WINDOW w AS (ORDER BY monthly_period)
)

SELECT
    monthly_period,

    ROUND(revenue, 2)
        AS monthly_revenue,

    ROUND(profit, 2)
        AS current_month_profit,

    ROUND(previous_profit, 2)
        AS previous_year_profit,

    ROUND(profit - previous_profit, 2)
        AS absolute_profit_change,

    CASE
        WHEN previous_profit > 0
        THEN ROUND(
            (profit - previous_profit)
            * 100.0 / previous_profit,
            2
        )
        ELSE NULL
    END AS yoy_profit_growth_pct,

    ROUND(profit_margin, 2)
        AS current_profit_margin,

    ROUND(previous_margin, 2)
        AS previous_profit_margin,

    ROUND(profit_margin - previous_margin, 2)
        AS margin_change_pp,

    CASE
        WHEN previous_profit IS NULL
            THEN 'No Previous Data'

        WHEN previous_profit < 0 AND profit > 0
            THEN 'Loss to Profit'

        WHEN previous_profit > 0 AND profit < 0
            THEN 'Profit to Loss'

        WHEN profit > previous_profit
            THEN 'Profit Improved'

        WHEN profit < previous_profit
            THEN 'Profit Declined'

        ELSE 'No Change'

    END AS profit_status

FROM monthly_comparison

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.7.3 Consolidated Monthly YoY Growth Report

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        COUNT(DISTINCT order_id)
            AS orders,

        COUNT(DISTINCT customer_id)
            AS customers,

        SUM(quantity) AS quantity,

        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0)
            AS aov,

        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0)
            AS margin

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        *,

        LAG(revenue, 12) OVER w AS prev_revenue,
        LAG(profit, 12) OVER w AS prev_profit,
        LAG(orders, 12) OVER w AS prev_orders,
        LAG(customers, 12) OVER w AS prev_customers,
        LAG(quantity, 12) OVER w AS prev_quantity,
        LAG(aov, 12) OVER w AS prev_aov,
        LAG(margin, 12) OVER w AS prev_margin

    FROM monthly_summary

    WINDOW w AS (ORDER BY monthly_period)
)

SELECT
    monthly_period,

    ROUND(
        (revenue - prev_revenue) * 100.0 /
        NULLIF(prev_revenue, 0), 2
    ) AS revenue_growth_pct,

    CASE
        WHEN prev_profit > 0
        THEN ROUND(
            (profit - prev_profit) * 100.0 /
            prev_profit, 2
        )
        ELSE NULL
    END AS profit_growth_pct,

    ROUND(
        (orders - prev_orders) * 100.0 /
        NULLIF(prev_orders, 0), 2
    ) AS order_growth_pct,

    ROUND(
        (customers - prev_customers) * 100.0 /
        NULLIF(prev_customers, 0), 2
    ) AS customer_growth_pct,

    ROUND(
        (quantity - prev_quantity) * 100.0 /
        NULLIF(prev_quantity, 0), 2
    ) AS quantity_growth_pct,

    ROUND(
        (aov - prev_aov) * 100.0 /
        NULLIF(prev_aov, 0), 2
    ) AS aov_growth_pct,

    ROUND(margin - prev_margin, 2)
        AS margin_change_pp

FROM monthly_comparison

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.7.4 Monthly YoY Growth Ranking

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        monthly_period,
        revenue,

        LAG(revenue, 12) OVER (
            ORDER BY monthly_period
        ) AS previous_revenue

    FROM monthly_summary
),

growth_summary AS (
    SELECT
        monthly_period,
        revenue,
        previous_revenue,

        (revenue - previous_revenue)
        * 100.0 /
        NULLIF(previous_revenue, 0)
            AS growth_percentage

    FROM monthly_comparison

    WHERE previous_revenue > 0
),

ranked_growth AS (
    SELECT
        *,

        DENSE_RANK() OVER (
            ORDER BY growth_percentage DESC
        ) AS highest_growth_rank,

        DENSE_RANK() OVER (
            ORDER BY growth_percentage ASC
        ) AS lowest_growth_rank

    FROM growth_summary
)

SELECT
    CASE
        WHEN highest_growth_rank = 1
            THEN 'Highest Growth'
        ELSE 'Lowest Growth'
    END AS performance_type,

    monthly_period,

    ROUND(revenue, 2)
        AS current_revenue,

    ROUND(previous_revenue, 2)
        AS previous_year_revenue,

    ROUND(revenue - previous_revenue, 2)
        AS absolute_revenue_change,

    ROUND(growth_percentage, 2)
        AS yoy_growth_percentage

FROM ranked_growth

WHERE highest_growth_rank = 1
   OR lowest_growth_rank = 1

ORDER BY highest_growth_rank;

USE retail_sales_db;

-- 5.4.7.5 Monthly YoY Growth Verification

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        COUNT(*) AS total_records,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        SUM(quantity) AS quantity,

        COUNT(DISTINCT order_id) AS orders,
        COUNT(DISTINCT customer_id) AS customers

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        *,

        LAG(monthly_period, 12) OVER w
            AS prev_period,

        LAG(revenue, 12) OVER w AS prev_revenue,
        LAG(profit, 12) OVER w AS prev_profit,
        LAG(orders, 12) OVER w AS prev_orders,
        LAG(customers, 12) OVER w AS prev_customers,
        LAG(quantity, 12) OVER w AS prev_quantity

    FROM monthly_summary

    WINDOW w AS (ORDER BY monthly_period)
),

validation_summary AS (
    SELECT
        COUNT(*) AS total_months,

        TIMESTAMPDIFF(
            MONTH,
            STR_TO_DATE(
                CONCAT(MIN(monthly_period), '-01'),
                '%Y-%m-%d'
            ),
            STR_TO_DATE(
                CONCAT(MAX(monthly_period), '-01'),
                '%Y-%m-%d'
            )
        ) + 1 AS calendar_months,

        SUM(total_records) AS total_records,

        ROUND(SUM(revenue), 2)
            AS reconciled_revenue,

        ROUND(SUM(profit), 2)
            AS reconciled_profit,

        SUM(quantity) AS reconciled_quantity,

        COUNT(prev_revenue)
            AS comparable_revenue_months,

        COUNT(prev_profit)
            AS comparable_profit_months,

        COUNT(prev_orders)
            AS comparable_order_months,

        COUNT(prev_customers)
            AS comparable_customer_months,

        COUNT(prev_quantity)
            AS comparable_quantity_months,

        SUM(CASE
            WHEN prev_period IS NULL
            THEN 1 ELSE 0
        END) AS unavailable_months,

        SUM(CASE
            WHEN prev_period IS NOT NULL
             AND TIMESTAMPDIFF(
                 MONTH,
                 STR_TO_DATE(
                     CONCAT(prev_period, '-01'),
                     '%Y-%m-%d'
                 ),
                 STR_TO_DATE(
                     CONCAT(monthly_period, '-01'),
                     '%Y-%m-%d'
                 )
             ) <> 12
            THEN 1 ELSE 0
        END) AS invalid_yoy_comparisons,

        SUM(CASE
            WHEN revenue > prev_revenue
            THEN 1 ELSE 0
        END) AS revenue_growth_months,

        SUM(CASE
            WHEN revenue < prev_revenue
            THEN 1 ELSE 0
        END) AS revenue_decline_months,

        SUM(CASE
            WHEN revenue = prev_revenue
            THEN 1 ELSE 0
        END) AS unchanged_months

    FROM monthly_comparison
)

SELECT
    *,

    CASE
        WHEN total_months = 48
         AND calendar_months = 48
         AND total_records = 9994
         AND reconciled_revenue = 2297200.86
         AND reconciled_profit = 286397.02
         AND reconciled_quantity = 37873

         AND comparable_revenue_months = 36
         AND comparable_profit_months = 36
         AND comparable_order_months = 36
         AND comparable_customer_months = 36
         AND comparable_quantity_months = 36

         AND unavailable_months = 12
         AND invalid_yoy_comparisons = 0

         AND (
             revenue_growth_months
             + revenue_decline_months
             + unchanged_months
         ) = 36

        THEN 'PASS'
        ELSE 'FAIL'

    END AS validation_status

FROM validation_summary;

USE retail_sales_db;

-- 5.4.8.1 Quarterly Revenue Growth Analysis

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS revenue

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

quarterly_comparison AS (
    SELECT
        *,

        LAG(revenue, 1) OVER w
            AS previous_quarter_revenue,

        LAG(revenue, 4) OVER w
            AS previous_year_revenue

    FROM quarterly_summary

    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
)

SELECT
    CONCAT(sales_year, '-Q', sales_quarter)
        AS quarterly_period,

    ROUND(revenue, 2)
        AS current_revenue,

    ROUND(previous_quarter_revenue, 2)
        AS previous_quarter_revenue,

    ROUND(revenue - previous_quarter_revenue, 2)
        AS qoq_revenue_change,

    ROUND(
        (revenue - previous_quarter_revenue)
        * 100.0 /
        NULLIF(previous_quarter_revenue, 0),
        2
    ) AS qoq_growth_pct,

    ROUND(previous_year_revenue, 2)
        AS previous_year_revenue,

    ROUND(revenue - previous_year_revenue, 2)
        AS yoy_revenue_change,

    ROUND(
        (revenue - previous_year_revenue)
        * 100.0 /
        NULLIF(previous_year_revenue, 0),
        2
    ) AS yoy_growth_pct

FROM quarterly_comparison

ORDER BY sales_year, sales_quarter;

USE retail_sales_db;

-- 5.4.8.2 Quarterly Profit and Margin Growth

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0) AS margin

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

quarterly_comparison AS (
    SELECT
        *,

        LAG(profit, 1) OVER w
            AS prev_quarter_profit,

        LAG(profit, 4) OVER w
            AS prev_year_profit,

        LAG(margin, 1) OVER w
            AS prev_quarter_margin,

        LAG(margin, 4) OVER w
            AS prev_year_margin

    FROM quarterly_summary

    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
)

SELECT
    CONCAT(sales_year, '-Q', sales_quarter)
        AS quarterly_period,

    ROUND(profit, 2)
        AS current_profit,

    ROUND(prev_quarter_profit, 2)
        AS previous_quarter_profit,

    ROUND(profit - prev_quarter_profit, 2)
        AS qoq_profit_change,

    CASE
        WHEN prev_quarter_profit > 0
        THEN ROUND(
            (profit - prev_quarter_profit)
            * 100.0 / prev_quarter_profit,
            2
        )
        ELSE NULL
    END AS qoq_profit_growth_pct,

    ROUND(prev_year_profit, 2)
        AS previous_year_profit,

    ROUND(profit - prev_year_profit, 2)
        AS yoy_profit_change,

    CASE
        WHEN prev_year_profit > 0
        THEN ROUND(
            (profit - prev_year_profit)
            * 100.0 / prev_year_profit,
            2
        )
        ELSE NULL
    END AS yoy_profit_growth_pct,

    ROUND(margin, 2)
        AS current_profit_margin,

    ROUND(margin - prev_quarter_margin, 2)
        AS qoq_margin_change_pp,

    ROUND(margin - prev_year_margin, 2)
        AS yoy_margin_change_pp

FROM quarterly_comparison

ORDER BY sales_year, sales_quarter;

USE retail_sales_db;

-- 5.4.8.3 Consolidated Quarterly Growth Report

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        COUNT(DISTINCT order_id) AS orders,
        COUNT(DISTINCT customer_id) AS customers,

        SUM(quantity) AS quantity,

        SUM(sales) /
        NULLIF(COUNT(DISTINCT order_id), 0)
            AS aov,

        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0)
            AS margin

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

quarterly_comparison AS (
    SELECT
        *,

        LAG(revenue, 1) OVER w AS revenue_qoq,
        LAG(revenue, 4) OVER w AS revenue_yoy,

        LAG(profit, 1) OVER w AS profit_qoq,
        LAG(profit, 4) OVER w AS profit_yoy,

        LAG(orders, 1) OVER w AS orders_qoq,
        LAG(orders, 4) OVER w AS orders_yoy,

        LAG(customers, 1) OVER w AS customers_qoq,
        LAG(customers, 4) OVER w AS customers_yoy,

        LAG(quantity, 1) OVER w AS quantity_qoq,
        LAG(quantity, 4) OVER w AS quantity_yoy,

        LAG(aov, 1) OVER w AS aov_qoq,
        LAG(aov, 4) OVER w AS aov_yoy,

        LAG(margin, 1) OVER w AS margin_qoq,
        LAG(margin, 4) OVER w AS margin_yoy

    FROM quarterly_summary

    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
)

SELECT
    CONCAT(sales_year, '-Q', sales_quarter)
        AS quarterly_period,

    ROUND(
        (revenue - revenue_qoq) * 100.0 /
        NULLIF(revenue_qoq, 0), 2
    ) AS qoq_revenue_growth_pct,

    ROUND(
        (revenue - revenue_yoy) * 100.0 /
        NULLIF(revenue_yoy, 0), 2
    ) AS yoy_revenue_growth_pct,

    CASE
        WHEN profit_qoq > 0
        THEN ROUND(
            (profit - profit_qoq) * 100.0 /
            profit_qoq, 2
        )
    END AS qoq_profit_growth_pct,

    CASE
        WHEN profit_yoy > 0
        THEN ROUND(
            (profit - profit_yoy) * 100.0 /
            profit_yoy, 2
        )
    END AS yoy_profit_growth_pct,

    ROUND(
        (orders - orders_qoq) * 100.0 /
        NULLIF(orders_qoq, 0), 2
    ) AS qoq_order_growth_pct,

    ROUND(
        (orders - orders_yoy) * 100.0 /
        NULLIF(orders_yoy, 0), 2
    ) AS yoy_order_growth_pct,

    ROUND(
        (customers - customers_qoq) * 100.0 /
        NULLIF(customers_qoq, 0), 2
    ) AS qoq_customer_growth_pct,

    ROUND(
        (customers - customers_yoy) * 100.0 /
        NULLIF(customers_yoy, 0), 2
    ) AS yoy_customer_growth_pct,

    ROUND(
        (quantity - quantity_qoq) * 100.0 /
        NULLIF(quantity_qoq, 0), 2
    ) AS qoq_quantity_growth_pct,

    ROUND(
        (quantity - quantity_yoy) * 100.0 /
        NULLIF(quantity_yoy, 0), 2
    ) AS yoy_quantity_growth_pct,

    ROUND(
        (aov - aov_qoq) * 100.0 /
        NULLIF(aov_qoq, 0), 2
    ) AS qoq_aov_growth_pct,

    ROUND(
        (aov - aov_yoy) * 100.0 /
        NULLIF(aov_yoy, 0), 2
    ) AS yoy_aov_growth_pct,

    ROUND(margin - margin_qoq, 2)
        AS qoq_margin_change_pp,

    ROUND(margin - margin_yoy, 2)
        AS yoy_margin_change_pp

FROM quarterly_comparison

ORDER BY sales_year, sales_quarter;

USE retail_sales_db;

-- 5.4.8.4 Best and Worst Quarterly Growth

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS revenue

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

quarterly_comparison AS (
    SELECT
        *,

        LAG(revenue, 1) OVER w
            AS prev_quarter_revenue,

        LAG(revenue, 4) OVER w
            AS prev_year_revenue

    FROM quarterly_summary

    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
),

growth_summary AS (
    SELECT
        'QoQ' AS growth_type,

        CONCAT(sales_year, '-Q', sales_quarter)
            AS quarterly_period,

        revenue,
        prev_quarter_revenue AS previous_revenue,

        (revenue - prev_quarter_revenue)
        * 100.0 /
        NULLIF(prev_quarter_revenue, 0)
            AS growth_percentage

    FROM quarterly_comparison

    WHERE prev_quarter_revenue > 0

    UNION ALL

    SELECT
        'YoY',

        CONCAT(sales_year, '-Q', sales_quarter),

        revenue,
        prev_year_revenue,

        (revenue - prev_year_revenue)
        * 100.0 /
        NULLIF(prev_year_revenue, 0)

    FROM quarterly_comparison

    WHERE prev_year_revenue > 0
),

ranked_growth AS (
    SELECT
        *,

        DENSE_RANK() OVER (
            PARTITION BY growth_type
            ORDER BY growth_percentage DESC
        ) AS highest_rank,

        DENSE_RANK() OVER (
            PARTITION BY growth_type
            ORDER BY growth_percentage ASC
        ) AS lowest_rank

    FROM growth_summary
)

SELECT
    growth_type,

    CASE
        WHEN highest_rank = 1
            THEN 'Highest Growth'
        ELSE 'Lowest Growth'
    END AS performance_type,

    quarterly_period,

    ROUND(revenue, 2)
        AS current_revenue,

    ROUND(previous_revenue, 2)
        AS previous_revenue,

    ROUND(growth_percentage, 2)
        AS growth_percentage

FROM ranked_growth

WHERE highest_rank = 1
   OR lowest_rank = 1

ORDER BY growth_type, highest_rank;

USE retail_sales_db;

-- 5.4.8.5 Quarterly Growth Verification

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,

        YEAR(order_date) * 4 +
        QUARTER(order_date) AS quarter_index,

        COUNT(*) AS total_records,
        SUM(sales) AS revenue,
        SUM(profit) AS profit,
        SUM(quantity) AS quantity

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        QUARTER(order_date),
        YEAR(order_date) * 4 +
        QUARTER(order_date)
),

quarterly_comparison AS (
    SELECT
        *,

        LAG(quarter_index, 1) OVER w
            AS prev_quarter_index,

        LAG(quarter_index, 4) OVER w
            AS prev_year_index,

        LAG(revenue, 1) OVER w
            AS prev_quarter_revenue,

        LAG(revenue, 4) OVER w
            AS prev_year_revenue,

        LAG(profit, 1) OVER w
            AS prev_quarter_profit,

        LAG(profit, 4) OVER w
            AS prev_year_profit

    FROM quarterly_summary

    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
),

validation_summary AS (
    SELECT
        COUNT(*) AS total_quarters,

        MAX(quarter_index) -
        MIN(quarter_index) + 1
            AS calendar_quarters,

        SUM(total_records) AS total_records,

        ROUND(SUM(revenue), 2)
            AS reconciled_revenue,

        ROUND(SUM(profit), 2)
            AS reconciled_profit,

        SUM(quantity) AS reconciled_quantity,

        COUNT(prev_quarter_revenue)
            AS comparable_qoq_quarters,

        COUNT(prev_year_revenue)
            AS comparable_yoy_quarters,

        COUNT(prev_quarter_profit)
            AS comparable_qoq_profit,

        COUNT(prev_year_profit)
            AS comparable_yoy_profit,

        SUM(CASE
            WHEN prev_quarter_index IS NOT NULL
             AND quarter_index -
                 prev_quarter_index <> 1
            THEN 1 ELSE 0
        END) AS invalid_qoq_comparisons,

        SUM(CASE
            WHEN prev_year_index IS NOT NULL
             AND quarter_index -
                 prev_year_index <> 4
            THEN 1 ELSE 0
        END) AS invalid_yoy_comparisons,

        SUM(CASE
            WHEN revenue > prev_quarter_revenue
            THEN 1 ELSE 0
        END) AS qoq_growth_quarters,

        SUM(CASE
            WHEN revenue < prev_quarter_revenue
            THEN 1 ELSE 0
        END) AS qoq_decline_quarters,

        SUM(CASE
            WHEN revenue = prev_quarter_revenue
            THEN 1 ELSE 0
        END) AS qoq_unchanged_quarters,

        SUM(CASE
            WHEN revenue > prev_year_revenue
            THEN 1 ELSE 0
        END) AS yoy_growth_quarters,

        SUM(CASE
            WHEN revenue < prev_year_revenue
            THEN 1 ELSE 0
        END) AS yoy_decline_quarters,

        SUM(CASE
            WHEN revenue = prev_year_revenue
            THEN 1 ELSE 0
        END) AS yoy_unchanged_quarters

    FROM quarterly_comparison
)

SELECT
    *,

    CASE
        WHEN total_quarters = 16
         AND calendar_quarters = 16
         AND total_records = 9994
         AND reconciled_revenue = 2297200.86
         AND reconciled_profit = 286397.02
         AND reconciled_quantity = 37873

         AND comparable_qoq_quarters = 15
         AND comparable_yoy_quarters = 12

         AND comparable_qoq_profit = 15
         AND comparable_yoy_profit = 12

         AND invalid_qoq_comparisons = 0
         AND invalid_yoy_comparisons = 0

         AND (
             qoq_growth_quarters +
             qoq_decline_quarters +
             qoq_unchanged_quarters
         ) = 15

         AND (
             yoy_growth_quarters +
             yoy_decline_quarters +
             yoy_unchanged_quarters
         ) = 12

        THEN 'PASS'
        ELSE 'FAIL'

    END AS validation_status

FROM validation_summary;

USE retail_sales_db;

-- 5.4.9.1 Annual Growth Performance Classification

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS revenue,
        SUM(profit) AS profit
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

annual_comparison AS (
    SELECT
        *,

        LAG(revenue) OVER w AS prev_revenue,
        LAG(profit) OVER w AS prev_profit

    FROM annual_summary

    WINDOW w AS (ORDER BY sales_year)
),

growth_summary AS (
    SELECT
        *,

        (revenue - prev_revenue) * 100.0 /
        NULLIF(prev_revenue, 0)
            AS revenue_growth,

        CASE
            WHEN prev_profit > 0
            THEN (profit - prev_profit) * 100.0 /
                 prev_profit
        END AS profit_growth

    FROM annual_comparison
)

SELECT
    sales_year,

    ROUND(revenue, 2) AS total_revenue,
    ROUND(profit, 2) AS total_profit,

    ROUND(revenue_growth, 2)
        AS revenue_growth_pct,

    CASE
        WHEN revenue_growth IS NULL
            THEN 'Not Comparable'
        WHEN revenue_growth >= 20
            THEN 'Strong Growth'
        WHEN revenue_growth >= 5
            THEN 'Moderate Growth'
        WHEN revenue_growth >= -5
            THEN 'Stable Performance'
        WHEN revenue_growth >= -20
            THEN 'Moderate Decline'
        ELSE 'Severe Decline'
    END AS revenue_performance,

    ROUND(profit_growth, 2)
        AS profit_growth_pct,

    CASE
        WHEN profit_growth IS NULL
            THEN 'Not Comparable'
        WHEN profit_growth >= 20
            THEN 'Strong Growth'
        WHEN profit_growth >= 5
            THEN 'Moderate Growth'
        WHEN profit_growth >= -5
            THEN 'Stable Performance'
        WHEN profit_growth >= -20
            THEN 'Moderate Decline'
        ELSE 'Severe Decline'
    END AS profit_performance

FROM growth_summary

ORDER BY sales_year;

USE retail_sales_db;

-- 5.4.9.2 Monthly Growth Performance Classification

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,

        SUM(sales) AS revenue

    FROM retail_sales

    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

monthly_comparison AS (
    SELECT
        *,

        LAG(revenue, 1) OVER w AS prev_month,
        LAG(revenue, 12) OVER w AS prev_year

    FROM monthly_summary

    WINDOW w AS (ORDER BY monthly_period)
),

growth_summary AS (
    SELECT
        *,

        (revenue - prev_month) * 100.0 /
        NULLIF(prev_month, 0) AS mom_growth,

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0) AS yoy_growth

    FROM monthly_comparison
)

SELECT
    monthly_period,

    ROUND(revenue, 2) AS monthly_revenue,

    ROUND(mom_growth, 2) AS mom_growth_pct,

    CASE
        WHEN mom_growth IS NULL
            THEN 'Not Comparable'
        WHEN mom_growth >= 20
            THEN 'Strong Growth'
        WHEN mom_growth >= 5
            THEN 'Moderate Growth'
        WHEN mom_growth >= -5
            THEN 'Stable Performance'
        WHEN mom_growth >= -20
            THEN 'Moderate Decline'
        ELSE 'Severe Decline'
    END AS mom_performance,

    ROUND(yoy_growth, 2) AS yoy_growth_pct,

    CASE
        WHEN yoy_growth IS NULL
            THEN 'Not Comparable'
        WHEN yoy_growth >= 20
            THEN 'Strong Growth'
        WHEN yoy_growth >= 5
            THEN 'Moderate Growth'
        WHEN yoy_growth >= -5
            THEN 'Stable Performance'
        WHEN yoy_growth >= -20
            THEN 'Moderate Decline'
        ELSE 'Severe Decline'
    END AS yoy_performance

FROM growth_summary

ORDER BY monthly_period;

USE retail_sales_db;

-- 5.4.9.3 Quarterly Business Performance Classification

WITH quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,

        SUM(sales) AS revenue

    FROM retail_sales

    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

quarterly_comparison AS (
    SELECT
        *,

        LAG(revenue, 1) OVER w AS prev_quarter,
        LAG(revenue, 4) OVER w AS prev_year

    FROM quarterly_summary

    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
),

growth_summary AS (
    SELECT
        *,

        (revenue - prev_quarter) * 100.0 /
        NULLIF(prev_quarter, 0) AS qoq_growth,

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0) AS yoy_growth

    FROM quarterly_comparison
)

SELECT
    CONCAT(sales_year, '-Q', sales_quarter)
        AS quarterly_period,

    ROUND(revenue, 2) AS quarterly_revenue,

    ROUND(qoq_growth, 2) AS qoq_growth_pct,

    ROUND(yoy_growth, 2) AS yoy_growth_pct,

    CASE
        WHEN qoq_growth IS NULL
          OR yoy_growth IS NULL
            THEN 'Insufficient Comparison Data'

        WHEN qoq_growth > 0 AND yoy_growth > 0
            THEN 'Dual Growth'

        WHEN qoq_growth < 0 AND yoy_growth > 0
            THEN 'Short-term Slowdown'

        WHEN qoq_growth > 0 AND yoy_growth < 0
            THEN 'Short-term Recovery'

        WHEN qoq_growth < 0 AND yoy_growth < 0
            THEN 'Dual Decline'

        ELSE 'Flat Comparison'
    END AS business_performance

FROM growth_summary

ORDER BY sales_year, sales_quarter;

USE retail_sales_db;

-- 5.4.9.4 Consolidated Growth Classification Distribution

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

annual_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER (
            ORDER BY sales_year
        ) AS prev_revenue
    FROM annual_summary
),

monthly_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER w AS prev_month,
        LAG(revenue, 12) OVER w AS prev_year
    FROM monthly_summary
    WINDOW w AS (ORDER BY monthly_period)
),

quarterly_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER w AS prev_quarter,
        LAG(revenue, 4) OVER w AS prev_year
    FROM quarterly_summary
    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
),

all_growth AS (
    SELECT
        'Annual YoY' AS growth_type,

        (revenue - prev_revenue) * 100.0 /
        NULLIF(prev_revenue, 0) AS growth_pct

    FROM annual_comparison

    UNION ALL

    SELECT
        'Monthly MoM',

        (revenue - prev_month) * 100.0 /
        NULLIF(prev_month, 0)

    FROM monthly_comparison

    UNION ALL

    SELECT
        'Monthly YoY',

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0)

    FROM monthly_comparison

    UNION ALL

    SELECT
        'Quarterly QoQ',

        (revenue - prev_quarter) * 100.0 /
        NULLIF(prev_quarter, 0)

    FROM quarterly_comparison

    UNION ALL

    SELECT
        'Quarterly YoY',

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0)

    FROM quarterly_comparison
),

classified_growth AS (
    SELECT
        growth_type,

        CASE
            WHEN growth_pct IS NULL
                THEN 'Not Comparable'
            WHEN growth_pct >= 20
                THEN 'Strong Growth'
            WHEN growth_pct >= 5
                THEN 'Moderate Growth'
            WHEN growth_pct >= -5
                THEN 'Stable Performance'
            WHEN growth_pct >= -20
                THEN 'Moderate Decline'
            ELSE 'Severe Decline'
        END AS performance_category

    FROM all_growth
)

SELECT
    growth_type,

    COUNT(*) AS total_periods,

    SUM(performance_category = 'Strong Growth')
        AS strong_growth,

    SUM(performance_category = 'Moderate Growth')
        AS moderate_growth,

    SUM(performance_category = 'Stable Performance')
        AS stable_performance,

    SUM(performance_category = 'Moderate Decline')
        AS moderate_decline,

    SUM(performance_category = 'Severe Decline')
        AS severe_decline,

    SUM(performance_category = 'Not Comparable')
        AS not_comparable,

    SUM(performance_category <> 'Not Comparable')
        AS comparable_periods

FROM classified_growth

GROUP BY growth_type

ORDER BY FIELD(
    growth_type,
    'Annual YoY',
    'Monthly MoM',
    'Monthly YoY',
    'Quarterly QoQ',
    'Quarterly YoY'
);

USE retail_sales_db;

-- 5.4.9.5 Growth Classification Verification

WITH period_summary AS (
    SELECT
        'Annual' AS period_type,
        CAST(YEAR(order_date) AS CHAR)
            AS reporting_period,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY CAST(YEAR(order_date) AS CHAR)

    UNION ALL

    SELECT
        'Monthly',
        DATE_FORMAT(order_date, '%Y-%m'),
        SUM(sales)
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')

    UNION ALL

    SELECT
        'Quarterly',
        CONCAT(
            YEAR(order_date),
            '-Q',
            QUARTER(order_date)
        ),
        SUM(sales)
    FROM retail_sales
    GROUP BY CONCAT(
        YEAR(order_date),
        '-Q',
        QUARTER(order_date)
    )
),

period_comparison AS (
    SELECT
        *,

        LAG(revenue, 1) OVER w AS prev_period,
        LAG(revenue, 4) OVER w AS prev_four,
        LAG(revenue, 12) OVER w AS prev_twelve

    FROM period_summary

    WINDOW w AS (
        PARTITION BY period_type
        ORDER BY reporting_period
    )
),

growth_summary AS (
    SELECT
        CASE
            WHEN period_type = 'Annual'
                THEN 'Annual YoY'
            WHEN period_type = 'Monthly'
                THEN 'Monthly MoM'
            ELSE 'Quarterly QoQ'
        END AS growth_type,

        (revenue - prev_period) * 100.0 /
        NULLIF(prev_period, 0) AS growth_pct

    FROM period_comparison

    UNION ALL

    SELECT
        'Monthly YoY',

        (revenue - prev_twelve) * 100.0 /
        NULLIF(prev_twelve, 0)

    FROM period_comparison
    WHERE period_type = 'Monthly'

    UNION ALL

    SELECT
        'Quarterly YoY',

        (revenue - prev_four) * 100.0 /
        NULLIF(prev_four, 0)

    FROM period_comparison
    WHERE period_type = 'Quarterly'
),

classified_growth AS (
    SELECT
        *,

        CASE
            WHEN growth_pct IS NULL
                THEN 'Not Comparable'
            WHEN growth_pct >= 20
                THEN 'Strong Growth'
            WHEN growth_pct >= 5
                THEN 'Moderate Growth'
            WHEN growth_pct >= -5
                THEN 'Stable Performance'
            WHEN growth_pct >= -20
                THEN 'Moderate Decline'
            ELSE 'Severe Decline'
        END AS performance_category

    FROM growth_summary
),

validation_summary AS (
    SELECT
        COUNT(*) AS total_periods,

        COUNT(DISTINCT growth_type)
            AS growth_types,

        COUNT(growth_pct)
            AS comparable_periods,

        SUM(growth_pct IS NULL)
            AS unavailable_periods,

        SUM(performance_category = 'Strong Growth')
            AS strong_growth,

        SUM(performance_category = 'Moderate Growth')
            AS moderate_growth,

        SUM(performance_category = 'Stable Performance')
            AS stable_performance,

        SUM(performance_category = 'Moderate Decline')
            AS moderate_decline,

        SUM(performance_category = 'Severe Decline')
            AS severe_decline,

        SUM(performance_category = 'Not Comparable')
            AS not_comparable,

        SUM(growth_pct > 0)
            AS positive_growth_periods,

        SUM(growth_pct < 0)
            AS negative_growth_periods,

        SUM(growth_pct = 0)
            AS unchanged_periods,

        SUM(
            CASE
                WHEN growth_pct IS NULL
                 AND performance_category = 'Not Comparable'
                    THEN 0
                WHEN growth_pct >= 20
                 AND performance_category = 'Strong Growth'
                    THEN 0
                WHEN growth_pct >= 5 AND growth_pct < 20
                 AND performance_category = 'Moderate Growth'
                    THEN 0
                WHEN growth_pct >= -5 AND growth_pct < 5
                 AND performance_category = 'Stable Performance'
                    THEN 0
                WHEN growth_pct >= -20 AND growth_pct < -5
                 AND performance_category = 'Moderate Decline'
                    THEN 0
                WHEN growth_pct < -20
                 AND performance_category = 'Severe Decline'
                    THEN 0
                ELSE 1
            END
        ) AS invalid_classifications

    FROM classified_growth
)

SELECT
    *,

    CASE
        WHEN total_periods = 132
         AND growth_types = 5
         AND comparable_periods = 113
         AND unavailable_periods = 19
         AND not_comparable = 19

         AND (
             strong_growth +
             moderate_growth +
             stable_performance +
             moderate_decline +
             severe_decline
         ) = 113

         AND positive_growth_periods = 69
         AND negative_growth_periods = 44
         AND unchanged_periods = 0
         AND invalid_classifications = 0

        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status

FROM validation_summary;

USE retail_sales_db;

-- 5.4.10.1 Consolidated Growth Business Insights

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY YEAR(order_date)
),

monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

annual_comparison AS (
    SELECT
        *,
        LAG(revenue) OVER (
            ORDER BY sales_year
        ) AS prev_revenue
    FROM annual_summary
),

monthly_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER w AS prev_month,
        LAG(revenue, 12) OVER w AS prev_year
    FROM monthly_summary
    WINDOW w AS (ORDER BY monthly_period)
),

quarterly_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER w AS prev_quarter,
        LAG(revenue, 4) OVER w AS prev_year
    FROM quarterly_summary
    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
),

all_growth AS (
    SELECT
        'Annual YoY' AS growth_type,
        CAST(sales_year AS CHAR)
            AS reporting_period,

        (revenue - prev_revenue) * 100.0 /
        NULLIF(prev_revenue, 0) AS growth_pct

    FROM annual_comparison

    UNION ALL

    SELECT
        'Monthly MoM',
        monthly_period,

        (revenue - prev_month) * 100.0 /
        NULLIF(prev_month, 0)

    FROM monthly_comparison

    UNION ALL

    SELECT
        'Monthly YoY',
        monthly_period,

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0)

    FROM monthly_comparison

    UNION ALL

    SELECT
        'Quarterly QoQ',
        CONCAT(sales_year, '-Q', sales_quarter),

        (revenue - prev_quarter) * 100.0 /
        NULLIF(prev_quarter, 0)

    FROM quarterly_comparison

    UNION ALL

    SELECT
        'Quarterly YoY',
        CONCAT(sales_year, '-Q', sales_quarter),

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0)

    FROM quarterly_comparison
),

ranked_growth AS (
    SELECT
        *,

        ROW_NUMBER() OVER (
            PARTITION BY growth_type
            ORDER BY growth_pct DESC,
                     reporting_period
        ) AS highest_rank,

        ROW_NUMBER() OVER (
            PARTITION BY growth_type
            ORDER BY growth_pct ASC,
                     reporting_period
        ) AS lowest_rank

    FROM all_growth

    WHERE growth_pct IS NOT NULL
)

SELECT
    growth_type,

    COUNT(*) AS comparable_periods,

    SUM(growth_pct > 0)
        AS positive_growth_periods,

    SUM(growth_pct < 0)
        AS negative_growth_periods,

    SUM(growth_pct = 0)
        AS unchanged_periods,

    ROUND(
        SUM(growth_pct > 0) * 100.0 /
        COUNT(*), 2
    ) AS growth_success_rate_pct,

    ROUND(AVG(growth_pct), 2)
        AS average_growth_pct,

    MAX(CASE
        WHEN highest_rank = 1
        THEN reporting_period
    END) AS highest_growth_period,

    ROUND(MAX(growth_pct), 2)
        AS highest_growth_pct,

    MAX(CASE
        WHEN lowest_rank = 1
        THEN reporting_period
    END) AS lowest_growth_period,

    ROUND(MIN(growth_pct), 2)
        AS lowest_growth_pct,

    SUM(growth_pct >= 20)
        AS strong_growth_periods,

    SUM(growth_pct < -20)
        AS severe_decline_periods

FROM ranked_growth

GROUP BY growth_type

ORDER BY FIELD(
    growth_type,
    'Annual YoY',
    'Monthly MoM',
    'Monthly YoY',
    'Quarterly QoQ',
    'Quarterly YoY'
);


USE retail_sales_db;

-- 5.4.10.2 Long-Term Growth and CAGR Analysis

WITH annual_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,

        SUM(sales) AS revenue,
        SUM(profit) AS profit,

        COUNT(DISTINCT order_id) AS orders,

        COUNT(DISTINCT customer_id) AS customers,

        SUM(quantity) AS quantity

    FROM retail_sales

    GROUP BY YEAR(order_date)
),

period_summary AS (
    SELECT
        MIN(sales_year) AS first_year,
        MAX(sales_year) AS last_year
    FROM annual_summary
),

growth_summary AS (
    SELECT
        a.sales_year AS starting_year,
        b.sales_year AS ending_year,

        b.sales_year - a.sales_year
            AS growth_intervals,

        a.revenue AS starting_revenue,
        b.revenue AS ending_revenue,

        a.profit AS starting_profit,
        b.profit AS ending_profit,

        a.orders AS starting_orders,
        b.orders AS ending_orders,

        a.customers AS starting_customers,
        b.customers AS ending_customers,

        a.quantity AS starting_quantity,
        b.quantity AS ending_quantity

    FROM annual_summary a

    CROSS JOIN annual_summary b
    CROSS JOIN period_summary p

    WHERE a.sales_year = p.first_year
      AND b.sales_year = p.last_year
)

SELECT
    starting_year,
    ending_year,
    growth_intervals,

    ROUND(starting_revenue, 2)
        AS starting_revenue,

    ROUND(ending_revenue, 2)
        AS ending_revenue,

    ROUND(
        ending_revenue - starting_revenue, 2
    ) AS absolute_revenue_growth,

    ROUND(
        (ending_revenue - starting_revenue)
        * 100.0 /
        NULLIF(starting_revenue, 0), 2
    ) AS total_revenue_growth_pct,

    ROUND(
        (
            POWER(
                ending_revenue /
                NULLIF(starting_revenue, 0),
                1.0 / NULLIF(growth_intervals, 0)
            ) - 1
        ) * 100, 2
    ) AS revenue_cagr_pct,

    ROUND(
        (ending_profit - starting_profit)
        * 100.0 /
        NULLIF(starting_profit, 0), 2
    ) AS total_profit_growth_pct,

    CASE
        WHEN starting_profit > 0
         AND ending_profit > 0
        THEN ROUND(
            (
                POWER(
                    ending_profit / starting_profit,
                    1.0 / NULLIF(growth_intervals, 0)
                ) - 1
            ) * 100, 2
        )
    END AS profit_cagr_pct,

    ROUND(
        (ending_orders - starting_orders)
        * 100.0 /
        NULLIF(starting_orders, 0), 2
    ) AS total_order_growth_pct,

    ROUND(
        (ending_customers - starting_customers)
        * 100.0 /
        NULLIF(starting_customers, 0), 2
    ) AS total_customer_growth_pct,

    ROUND(
        (ending_quantity - starting_quantity)
        * 100.0 /
        NULLIF(starting_quantity, 0), 2
    ) AS total_quantity_growth_pct

FROM growth_summary;

USE retail_sales_db;

-- 5.4.12 Final Growth Analysis Verification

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

monthly_summary AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')
            AS monthly_period,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

quarterly_summary AS (
    SELECT
        YEAR(order_date) AS sales_year,
        QUARTER(order_date) AS sales_quarter,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY
        YEAR(order_date),
        QUARTER(order_date)
),

annual_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER (
            ORDER BY sales_year
        ) AS prev_revenue
    FROM annual_summary
),

monthly_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER w AS prev_month,
        LAG(revenue, 12) OVER w AS prev_year
    FROM monthly_summary
    WINDOW w AS (ORDER BY monthly_period)
),

quarterly_comparison AS (
    SELECT
        *,
        LAG(revenue, 1) OVER w AS prev_quarter,
        LAG(revenue, 4) OVER w AS prev_year
    FROM quarterly_summary
    WINDOW w AS (
        ORDER BY sales_year, sales_quarter
    )
),

all_growth AS (
    SELECT
        'Annual YoY' AS growth_type,
        CAST(sales_year AS CHAR) AS reporting_period,

        (revenue - prev_revenue) * 100.0 /
        NULLIF(prev_revenue, 0) AS growth_pct

    FROM annual_comparison

    UNION ALL

    SELECT
        'Monthly MoM',
        monthly_period,

        (revenue - prev_month) * 100.0 /
        NULLIF(prev_month, 0)

    FROM monthly_comparison

    UNION ALL

    SELECT
        'Monthly YoY',
        monthly_period,

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0)

    FROM monthly_comparison

    UNION ALL

    SELECT
        'Quarterly QoQ',
        CONCAT(sales_year, '-Q', sales_quarter),

        (revenue - prev_quarter) * 100.0 /
        NULLIF(prev_quarter, 0)

    FROM quarterly_comparison

    UNION ALL

    SELECT
        'Quarterly YoY',
        CONCAT(sales_year, '-Q', sales_quarter),

        (revenue - prev_year) * 100.0 /
        NULLIF(prev_year, 0)

    FROM quarterly_comparison
),

long_term_summary AS (
    SELECT
        MAX(CASE
            WHEN sales_year = 2014
            THEN revenue
        END) AS starting_revenue,

        MAX(CASE
            WHEN sales_year = 2017
            THEN revenue
        END) AS ending_revenue,

        MAX(CASE
            WHEN sales_year = 2014
            THEN profit
        END) AS starting_profit,

        MAX(CASE
            WHEN sales_year = 2017
            THEN profit
        END) AS ending_profit

    FROM annual_summary
),

validation AS (

    SELECT
        1 AS check_id,
        'Total Dataset Records' AS validation_check,
        9994.00 AS expected_value,
        SUM(total_records) AS actual_value
    FROM annual_summary

    UNION ALL

    SELECT 2, 'Total Revenue',
        2297200.86, ROUND(SUM(revenue), 2)
    FROM annual_summary

    UNION ALL

    SELECT 3, 'Total Profit',
        286397.02, ROUND(SUM(profit), 2)
    FROM annual_summary

    UNION ALL

    SELECT 4, 'Total Quantity',
        37873, SUM(quantity)
    FROM annual_summary

    UNION ALL

    SELECT 5, 'Annual Reporting Periods',
        4, COUNT(*)
    FROM annual_summary

    UNION ALL

    SELECT 6, 'Monthly Reporting Periods',
        48, COUNT(*)
    FROM monthly_summary

    UNION ALL

    SELECT 7, 'Quarterly Reporting Periods',
        16, COUNT(*)
    FROM quarterly_summary

    UNION ALL

    SELECT 8, 'Annual YoY Comparisons',
        3, COUNT(growth_pct)
    FROM all_growth
    WHERE growth_type = 'Annual YoY'

    UNION ALL

    SELECT 9, 'Monthly MoM Comparisons',
        47, COUNT(growth_pct)
    FROM all_growth
    WHERE growth_type = 'Monthly MoM'

    UNION ALL

    SELECT 10, 'Monthly YoY Comparisons',
        36, COUNT(growth_pct)
    FROM all_growth
    WHERE growth_type = 'Monthly YoY'

    UNION ALL

    SELECT 11, 'Quarterly QoQ Comparisons',
        15, COUNT(growth_pct)
    FROM all_growth
    WHERE growth_type = 'Quarterly QoQ'

    UNION ALL

    SELECT 12, 'Quarterly YoY Comparisons',
        12, COUNT(growth_pct)
    FROM all_growth
    WHERE growth_type = 'Quarterly YoY'

    UNION ALL

    SELECT 13, 'Total Reporting Comparisons',
        132, COUNT(*)
    FROM all_growth

    UNION ALL

    SELECT 14, 'Total Comparable Periods',
        113, COUNT(growth_pct)
    FROM all_growth

    UNION ALL

    SELECT 15, 'Unavailable Comparisons',
        19, SUM(growth_pct IS NULL)
    FROM all_growth

    UNION ALL

    SELECT 16, 'Positive Growth Periods',
        69, SUM(growth_pct > 0)
    FROM all_growth

    UNION ALL

    SELECT 17, 'Negative Growth Periods',
        44, SUM(growth_pct < 0)
    FROM all_growth

    UNION ALL

    SELECT 18, 'Unchanged Periods',
        0, SUM(growth_pct = 0)
    FROM all_growth

    UNION ALL

    SELECT 19, 'Strong Growth Periods',
        52, SUM(growth_pct >= 20)
    FROM all_growth

    UNION ALL

    SELECT 20, 'Moderate Growth Periods',
        13, SUM(
            growth_pct >= 5
            AND growth_pct < 20
        )
    FROM all_growth

    UNION ALL

    SELECT 21, 'Stable Performance Periods',
        11, SUM(
            growth_pct >= -5
            AND growth_pct < 5
        )
    FROM all_growth

    UNION ALL

    SELECT 22, 'Moderate Decline Periods',
        16, SUM(
            growth_pct >= -20
            AND growth_pct < -5
        )
    FROM all_growth

    UNION ALL

    SELECT 23, 'Severe Decline Periods',
        21, SUM(growth_pct < -20)
    FROM all_growth

    UNION ALL

    SELECT 24, 'Highest Monthly MoM Growth',
        1132.13, ROUND(MAX(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Monthly MoM'

    UNION ALL

    SELECT 25, 'Lowest Monthly MoM Growth',
        -75.25, ROUND(MIN(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Monthly MoM'

    UNION ALL

    SELECT 26, 'Highest Monthly YoY Growth',
        164.42, ROUND(MAX(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Monthly YoY'

    UNION ALL

    SELECT 27, 'Lowest Monthly YoY Growth',
        -30.46, ROUND(MIN(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Monthly YoY'

    UNION ALL

    SELECT 28, 'Highest Quarterly QoQ Growth',
        65.90, ROUND(MAX(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Quarterly QoQ'

    UNION ALL

    SELECT 29, 'Lowest Quarterly QoQ Growth',
        -61.67, ROUND(MIN(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Quarterly QoQ'

    UNION ALL

    SELECT 30, 'Highest Quarterly YoY Growth',
        52.69, ROUND(MAX(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Quarterly YoY'

    UNION ALL

    SELECT 31, 'Lowest Quarterly YoY Growth',
        -9.31, ROUND(MIN(growth_pct), 2)
    FROM all_growth
    WHERE growth_type = 'Quarterly YoY'

    UNION ALL

    SELECT 32, 'Total Long-Term Revenue Growth',
        51.41,
        ROUND(
            (ending_revenue - starting_revenue)
            * 100.0 /
            NULLIF(starting_revenue, 0), 2
        )
    FROM long_term_summary

    UNION ALL

    SELECT 33, 'Revenue CAGR',
        14.83,
        ROUND(
            (
                POWER(
                    ending_revenue /
                    NULLIF(starting_revenue, 0),
                    1.0 / 3
                ) - 1
            ) * 100, 2
        )
    FROM long_term_summary

    UNION ALL

    SELECT 34, 'Total Long-Term Profit Growth',
        88.60,
        ROUND(
            (ending_profit - starting_profit)
            * 100.0 /
            NULLIF(starting_profit, 0), 2
        )
    FROM long_term_summary

    UNION ALL

    SELECT 35, 'Profit CAGR',
        23.50,
        ROUND(
            (
                POWER(
                    ending_profit /
                    NULLIF(starting_profit, 0),
                    1.0 / 3
                ) - 1
            ) * 100, 2
        )
    FROM long_term_summary
),

validation_results AS (
    SELECT
        check_id,
        validation_check,
        expected_value,
        actual_value,

        ROUND(
            actual_value - expected_value, 2
        ) AS difference,

        CASE
            WHEN actual_value = expected_value
                THEN 'PASS'
            ELSE 'FAIL'
        END AS validation_status

    FROM validation
)

SELECT
    *,

    COUNT(*) OVER () AS total_checks,

    SUM(validation_status = 'PASS') OVER ()
        AS passed_checks,

    SUM(validation_status = 'FAIL') OVER ()
        AS failed_checks,

    CASE
        WHEN SUM(
            validation_status = 'FAIL'
        ) OVER () = 0
            THEN 'PASS'
        ELSE 'REVIEW REQUIRED'
    END AS final_status

FROM validation_results

ORDER BY check_id;

USE retail_sales_db;

-- 5.13 Product Revenue Pareto Analysis

WITH product_summary AS (
    SELECT
        product_id,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY product_id
),

pareto_analysis AS (
    SELECT
        product_id,
        revenue,
        SUM(revenue) OVER () AS total_revenue,
        SUM(revenue) OVER (
            ORDER BY revenue DESC, product_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS cumulative_revenue
    FROM product_summary
)

SELECT
    COUNT(*) AS total_products,

    SUM(
        CASE
            WHEN cumulative_revenue - revenue
                 < total_revenue * 0.80
            THEN 1 ELSE 0
        END
    ) AS key_products,

    ROUND(
        SUM(
            CASE
                WHEN cumulative_revenue - revenue
                     < total_revenue * 0.80
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS key_products_pct,

    ROUND(
        SUM(
            CASE
                WHEN cumulative_revenue - revenue
                     < total_revenue * 0.80
                THEN revenue ELSE 0
            END
        ), 2
    ) AS key_products_revenue,

    ROUND(
        SUM(
            CASE
                WHEN cumulative_revenue - revenue
                     < total_revenue * 0.80
                THEN revenue ELSE 0
            END
        ) * 100.0 / NULLIF(MAX(total_revenue), 0), 2
    ) AS revenue_contribution_pct

FROM pareto_analysis;

