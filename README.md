# Retail Sales Performance Analysis

### End-to-End Data Analytics Project

![Excel](https://img.shields.io/badge/Excel-217346?style=flat&logo=microsoftexcel&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-10243E?style=flat)

## Project Overview

An end-to-end retail data analytics project designed to
evaluate sales performance, profitability, customer
behaviour, product demand, regional performance and
operational efficiency.

The project analyses 9,994 retail transaction line items
from 2014 to 2017 and transforms raw data into actionable
business insights through SQL analysis and an interactive
Power BI dashboard.

## Dashboard Preview

![Retail Sales Dashboard](images/Retail_Sales_Dashboard.png)

## Business Objectives

- Monitor revenue, profit and profitability.
- Analyse monthly and annual sales trends.
- Identify high-performing products and categories.
- Evaluate regional and customer segment performance.
- Analyse discount impact and loss-making transactions.
- Provide actionable business recommendations.

## Tools and Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Data cleaning and validation |
| Power Query | Data transformation and preparation |
| MySQL | Database management and business analysis |
| SQL | CTEs, joins, aggregations and window functions |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations and time intelligence |
| Git and GitHub | Version control and documentation |
| VS Code | Project development |

## Dataset Overview

| Attribute | Details |
|---|---|
| Dataset | Sample Superstore |
| Records | 9,994 |
| Columns | 21 |
| Period | 2014-2017 |
| Unique Orders | 5,009 |
| Unique Customers | 793 |
| Unique Products | 1,862 |
| Regions | 4 |
| Categories | 3 |
| Subcategories | 17 |

The original dataset, processed dataset, Excel workbook and Power BI project file are not distributed in this repository. The dashboard preview, SQL scripts and analytical documentation are provided for portfolio demonstration.

**Dataset Source:**

[Kaggle - Sample Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

The dataset is used for educational and portfolio purposes.
Original dataset ownership remains with its respective
rights holders.

## Project Workflow

Raw Dataset
    -> Excel and Power Query
    -> Data Cleaning and Validation
    -> MySQL Database
    -> SQL Business Analysis
    -> Power BI Data Modelling
    -> DAX Measures
    -> Interactive Dashboard
    -> Business Recommendations

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Total Quantity Sold | 37,873 |
| Average Order Value | $458.61 |
| Average Discount | 15.62% |
| Average Shipping Days | 3.96 |
| Revenue Growth (2014-2017) | 51.41% |

## Annual Revenue Growth

| Year | YoY Revenue Growth |
|---|---:|
| 2014 | Not Applicable |
| 2015 | -2.83% |
| 2016 | 29.47% |
| 2017 | 20.36% |

## Key Business Insights

- Revenue increased by 51.41% between 2014 and 2017.
- 2017 recorded the highest annual revenue.
- November was the peak seasonal revenue month.
- February recorded the lowest seasonal revenue.
- 414 products generated 80.04% of total revenue.
- 1,871 transaction line items recorded negative profit.
- Overall business profit margin was 12.47%.

## SQL Analysis

The SQL analysis covers:

- Executive KPI analysis
- Monthly and annual sales trends
- Year-over-year and month-over-month growth
- Product and category performance
- Regional sales performance
- Customer segmentation
- Discount and profitability analysis
- Shipping performance
- Pareto analysis
- Analytical SQL views

SQL techniques include aggregate functions, CASE
expressions, subqueries, CTEs, window functions,
LAG(), DENSE_RANK() and database views.

## Power BI Dashboard Features

- Five executive KPI cards
- Monthly revenue trend
- Annual revenue growth
- Revenue by category
- Top five products by revenue
- Revenue by region
- Revenue by customer segment
- Four interactive dropdown slicers
- Sixteen DAX measures
- Date dimension and relational data model
- Interactive filtering and dynamic tooltips

## Business Recommendations

1. Prioritise high-revenue and profitable products.
2. Review loss-making products and discount policies.
3. Prepare inventory before peak seasonal demand.
4. Improve customer retention and loyalty programmes.
5. Allocate resources based on regional performance.
6. Improve order processing and dispatch efficiency.
7. Monitor business performance through interactive KPIs.

## Project Structure

```text
Retail_Sales_Performance_Analysis/
|
|-- data/
|   |-- raw/
|   |-- processed/
|
|-- sql/
|   |-- 01_database_creation.sql
|   |-- 02_table_creation.sql
|   |-- 03_data_import.sql
|   |-- 04_data_validation.sql
|   |-- 05_business_analysis.sql
|   |-- 06_advanced_analysis.sql
|   |-- 07_analytical_views.sql
|
|-- dashboard/
|   |-- Retail_Sales_Dashboard.pbix
|
|-- reports/
|   |-- Final_Business_Report.md
|
|-- images/
|   |-- Retail_Sales_Dashboard.png
|
|-- README.md
|-- .gitignore
```

## Project Documentation

[Final Business Report](reports/Final_Business_Report.md)

[SQL Business Analysis](sql/05_business_analysis.sql)

[Advanced SQL Analysis](sql/06_advanced_analysis.sql)

## How to Reproduce the Analysis

1. Obtain the original dataset from the source link.
2. Clean and validate the dataset using Power Query.
3. Create the MySQL database and table.
4. Update the data import path for your local environment.
5. Import the cleaned dataset and execute the SQL queries.
6. Connect Power BI to the cleaned dataset.
7. Create the data model, DAX measures and dashboard.

## Limitations

- The dataset represents historical retail data.
- Findings may not reflect current market conditions.
- Observed relationships do not establish causation.
- Shipping duration represents order-to-dispatch time,
  not confirmed customer delivery time.

## Skills Demonstrated

Data Cleaning | SQL | MySQL | Advanced Excel |
Power Query | Power BI | DAX | Data Modelling |
Data Visualisation | KPI Reporting |
Business Intelligence | Exploratory Data Analysis |
Business Reporting | Problem Solving

## Author

**Nagendra Kumar Pradhan**

Data Analyst | Excel | SQL | Power BI

---

This project was developed as a practical Data Analytics
portfolio project demonstrating end-to-end analytical
and business intelligence capabilities.
