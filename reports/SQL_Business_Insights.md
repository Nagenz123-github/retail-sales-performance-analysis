
# Retail Sales Performance Analysis

## SQL Business Insights Report

**Author:** Nagendra Kumar Pradhan  
**Project:** Retail Sales Performance Analysis  
**Database:** retail_sales_db  
**Database Engine:** MySQL  
**Dataset:** Sample Superstore  
**Analysis Period:** 2014–2017  
**Phase:** 5 — Advanced SQL Business Analysis  

---

## 1. Introduction

This project analyses historical retail sales data to identify
business performance trends, profitability challenges, customer
purchasing behaviour and operational improvement opportunities.

MySQL is used to perform business analysis and generate
actionable insights for management decision-making.

## 2. Business Objectives

- Evaluate overall revenue and profitability.
- Analyse annual and monthly sales trends.
- Identify high-performing and loss-making products.
- Evaluate regional and geographical performance.
- Understand customer purchasing behaviour.
- Investigate discount practices and profitability.
- Evaluate shipping efficiency.
- Develop actionable business recommendations.
- Establish KPIs for Power BI dashboard development.

## 3. Dataset Overview

| Parameter | Value |
|---|---:|
| Total Records | 9,994 |
| Total Columns | 21 |
| Unique Orders | 5,009 |
| Unique Customers | 793 |
| Unique Product IDs | 1,862 |
| Product Categories | 3 |
| Product Subcategories | 17 |
| Regions | 4 |
| Customer Segments | 3 |
| Shipping Modes | 4 |
| Analysis Period | 2014–2017 |

## 4. Data Quality Summary

The dataset was cleaned using Microsoft Excel Power Query
and imported into MySQL for advanced business analysis.

- Missing Values: 0
- Duplicate Row IDs: 0
- Invalid Sales Values: 0
- Invalid Quantity Values: 0
- Invalid Discount Values: 0
- Invalid Shipping Dates: 0
- Consolidated SQL Validation Checks Passed: 20/20

One potential duplicate business record was identified
and retained pending source-level confirmation.

## 5. Advanced SQL Business Analysis

### 5.1 Business Objectives and Analytical Setup

The analytical environment was successfully established
using MySQL.

The retail_sales database table was validated and
prepared for business KPI calculations.

### 5.2 Executive KPI Analysis

#### Executive Summary

The retail company generated approximately $2.30 million
in revenue and $286,397 in recorded profit during the
four-year analysis period.

The analysis establishes a baseline for financial
performance, customer behaviour, profitability,
discount practices and shipping efficiency.

#### Executive KPI Summary

| KPI | Result |
|---|---:|
| Total Revenue | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Unique Product IDs | 1,862 |
| Total Units Sold | 37,873 |
| Average Order Value | $458.61 |
| Average Orders per Customer | 6.32 |
| Average Units per Order | 7.56 |
| Average Discount | 15.62% |
| Maximum Discount | 80% |
| Profitable Records | 8,058 |
| Loss-Making Records | 1,871 |
| Break-Even Records | 65 |
| Profitable Percentage | 80.63% |
| Loss-Making Percentage | 18.72% |
| Break-Even Percentage | 0.65% |
| Average Shipping Duration | 3.96 days |
| Minimum Shipping Duration | 0 days |
| Maximum Shipping Duration | 7 days |
| Same-Day Shipping Records | 519 |
| Same-Day Shipping Rate | 5.19% |

#### Key Business Findings

##### 1. Financial Performance

The company generated $2,297,200.86 in revenue and
$286,397.02 in profit, achieving an overall recorded
profit margin of 12.47%.

Management should monitor both revenue growth and
profitability to support sustainable business performance.

##### 2. Profitability Challenges

A total of 1,871 transaction line items generated losses,
representing approximately 18.72% of all records.

Further analysis is required to identify loss-making
products, categories, regions and discount levels.

##### 3. Customer Performance

The company served 793 unique customers across
5,009 unique orders.

Customers placed approximately 6.32 orders on average
during the entire four-year analysis period.

Customer segmentation can help identify high-value
customers and potential repeat-purchase opportunities.

##### 4. Discount Performance

The average unweighted discount rate was 15.62%,
with a maximum recorded discount of 80%.

Further analysis is required to evaluate the relationship
between discount levels and profitability.

##### 5. Shipping Efficiency

The average order-to-shipment duration was 3.96 days.

Standard Class was the most frequently recorded shipping
mode, accounting for approximately 59.72% of line items.

A total of 519 line items were shipped on the order date.

##### 6. Product Portfolio

The company sold 37,873 units across 1,862 unique
product IDs, three product categories and 17 subcategories.

Product-level analysis can help identify revenue
contributors and profitability improvement opportunities.

#### Business Recommendations

| Priority | Recommendation |
|---|---|
| High | Investigate loss-making products |
| High | Review discount practices |
| High | Evaluate category profitability |
| Medium | Identify high-value customers |
| Medium | Improve shipping efficiency |
| Medium | Analyse regional performance |
| Medium | Monitor annual and monthly sales trends |
| Medium | Develop executive KPI dashboards |

#### Analytical Limitations

- The dataset represents historical US retail transactions.
- The analysis period is limited to 2014–2017.
- Each record represents a transaction line item.
- Shipping duration does not represent delivery time.
- Discount averages are unweighted line-item averages.
- Discount-related associations do not establish causation.
- Customer purchasing averages cover the entire period.
- One potential duplicate record remains under observation.
- Recommendations require further analysis before implementation.

#### Executive KPI Analysis Conclusion

The executive KPI analysis establishes a comprehensive
baseline for evaluating overall retail business performance.

The findings highlight opportunities for profitability
improvement, customer value optimisation, discount
evaluation and operational efficiency.

Further SQL analysis will investigate these opportunities
across products, customers, regions and time periods.


#### Final Executive KPI Verification

| Verification Parameter | Result |
|---|---|
| Executive Analytical Queries | 14 |
| Final Verification Queries | 1 |
| Executive KPIs | 25 |
| Vertical Management Report KPIs | 15 |
| Final KPI Validation Checks | 15 |
| Passed Checks | 15 |
| Failed Checks | 0 |
| Required Deliverables | 3 |
| Deliverables Verified | 3 |
| Final Status | PASS |

All selected executive KPIs were reconciled against
previously established reference values.

SQL scripts, business documentation and screenshot
evidence were saved and reviewed.

Step 5.2 - Executive KPI Analysis: COMPLETED.

## 5.3 Annual and Monthly Sales Trends

### Analysis Overview

The analysis covers 9,994 retail transaction line items across 2014–2017, including 4 annual periods, 16 quarterly periods and 48 monthly periods.

### Key Financial Findings

- Total revenue: $2,297,200.86
- Total profit: $286,397.02
- Overall profit margin: 12.47%
- Average monthly revenue: $47,858.35
- Highest annual revenue: 2017
- Lowest annual revenue: 2015
- Highest annual profit margin: 2016
- Revenue contribution of 2017: 31.92%

### Period Performance and Seasonality

- Highest revenue quarter: 2017-Q4
- Lowest revenue quarter: 2015-Q1
- Highest revenue month: 2017-11
- Lowest revenue month: 2014-02
- Highest profit month: 2016-12
- Lowest profit month: 2015-01
- Peak seasonal month: November
- Lowest seasonal month: February
- Loss-making months: 2014-2017

### Business Recommendations

1. Prepare inventory and staffing before historically high-demand months.
2. Investigate products and discounts associated with loss-making periods.
3. Test targeted marketing campaigns during low-demand months.
4. Monitor profit margins alongside revenue growth.
5. Use monthly and quarterly performance for budgeting and resource allocation.
6. Develop an interactive Power BI dashboard for ongoing performance monitoring.

### Analytical Limitations

- The dataset represents historical US retail transactions from 2014–2017.
- Seasonal averages do not remove long-term growth trends.
- Historical performance does not guarantee future results.
- Observed associations do not establish causation.
- One potential duplicate business record was retained during data validation.

### Validation

Annual, quarterly, monthly and seasonal financial totals were reconciled with executive KPIs. Annual and monthly contribution percentages reconciled to 100%.

Step 5.3.9 - Business Insights and Recommendations: COMPLETED.


### 5.3.11 Final Sales Trend Analysis Verification

| Verification Parameter | Result |
|---|---|
| Annual reporting periods | 4 |
| Quarterly reporting periods | 16 |
| Monthly reporting periods | 48 |
| Seasonal months | 12 |
| Analytical and reconciliation queries | 16 |
| Final verification queries | 1 |
| Total SQL queries | 17 |
| Final validation checks | 20 |
| Passed checks | 20 |
| Failed checks | 0 |
| Portfolio screenshots | 7 |
| Required deliverables | 9 |
| Missing files | 0 |
| Empty files | 0 |

### Final Conclusion

Annual, quarterly and monthly revenue and profit totals were successfully reconciled with the executive financial KPIs. Seasonal performance, historical reporting periods and selected business findings were validated. Annual and monthly contribution percentages were previously verified to reconcile to 100%.

All analytical SQL queries, business insights documentation and supporting screenshots have been saved and verified.

**Step 5.3 - Annual and Monthly Sales Trends: COMPLETED.**

## 5.4 Year-over-Year and Month-over-Month Growth Analysis

### 5.4.1 Executive Summary

The growth analysis evaluated the historical financial and operational performance of the Sample Superstore retail dataset between 2014 and 2017.

The analysis incorporated annual Year-over-Year (YoY), monthly Month-over-Month (MoM), monthly YoY, quarterly Quarter-over-Quarter (QoQ), and quarterly YoY growth comparisons.

A total of 132 reporting comparisons were generated, of which 113 were comparable and 19 lacked an appropriate previous-period baseline.

### 5.4.2 Analytical Methodology

- Common Table Expressions (CTEs)
- SQL window functions
- LAG() with offsets of 1, 4 and 12
- Conditional aggregation
- DENSE_RANK() and ROW_NUMBER()
- CASE-based performance classification
- Compound Annual Growth Rate (CAGR)
- Financial reconciliation and calendar continuity validation

### 5.4.3 Annual Growth Performance

| Year | Revenue (USD) | YoY Revenue Growth |
|---|---:|---:|
| 2014 | 484,247.50 | Not Available |
| 2015 | 470,532.51 | -2.83% |
| 2016 | 609,205.60 | 29.47% |
| 2017 | 733,215.26 | 20.36% |

Revenue increased by approximately 51.41% between 2014 and 2017.

The strongest annual revenue growth occurred in 2016, while 2017 recorded the highest absolute annual revenue.

### 5.4.4 Monthly MoM Growth Analysis

- Total monthly periods: 48
- Comparable periods: 47
- Positive growth months: 21
- Negative growth months: 26
- Unchanged months: 0
- Positive growth frequency: 44.68%
- Highest growth month: March 2014
- Highest growth rate: 1132.13%
- Lowest growth month: January 2016
- Lowest growth rate: -75.25%

Monthly revenue demonstrated substantial short-term volatility. Exceptional growth percentages should be interpreted alongside absolute revenue changes and previous-period baseline values.

### 5.4.5 Monthly YoY Growth Analysis

- Comparable periods: 36
- Positive growth months: 25
- Negative growth months: 11
- Unchanged months: 0
- Positive growth frequency: 69.44%
- Highest growth month: February 2015
- Highest growth rate: 164.42%
- Lowest growth month: March 2015
- Lowest growth rate: -30.46%

Monthly YoY comparisons indicated generally favourable annual growth despite short-term revenue fluctuations.

### 5.4.6 Quarterly Growth Analysis

| Indicator | QoQ | YoY |
|---|---:|---:|
| Comparable quarters | 15 | 12 |
| Positive growth quarters | 12 | 9 |
| Negative growth quarters | 3 | 3 |
| Unchanged quarters | 0 | 0 |
| Positive growth frequency | 80.00% | 75.00% |
| Highest growth period | 2014-Q3 | 2016-Q2 |
| Highest growth rate | 65.90% | 52.69% |
| Lowest growth period | 2015-Q1 | 2015-Q3 |
| Lowest growth rate | -61.67% | -9.31% |

### 5.4.7 Growth Performance Classification

The following project-defined thresholds were applied to unrounded revenue growth percentages.

| Classification | Growth Threshold |
|---|---|
| Strong Growth | At least 20% |
| Moderate Growth | At least 5% but below 20% |
| Stable Performance | At least -5% but below 5% |
| Moderate Decline | At least -20% but below -5% |
| Severe Decline | Below -20% |

| Comparison | Strong Growth | Moderate Growth | Stable | Moderate Decline | Severe Decline |
|---|---:|---:|---:|---:|---:|
| Annual YoY | 2 | 0 | 1 | 0 | 0 |
| Monthly MoM | 19 | 2 | 3 | 9 | 14 |
| Monthly YoY | 17 | 6 | 4 | 5 | 4 |
| Quarterly QoQ | 9 | 3 | 0 | 0 | 3 |
| Quarterly YoY | 5 | 2 | 3 | 2 | 0 |
| Total | 52 | 13 | 11 | 16 | 21 |

### 5.4.8 Key Business Insights

1. The business demonstrated long-term revenue expansion between 2014 and 2017.
2. Monthly MoM revenue performance was highly volatile.
3. Monthly YoY performance was generally more favourable than MoM performance.
4. Quarterly growth comparisons indicated frequent positive revenue growth.
5. Severe declines occurred more frequently in monthly MoM comparisons than quarterly YoY comparisons.
6. The annual revenue growth rate slowed in 2017 compared with 2016.
7. Revenue growth should be evaluated alongside profit growth, profit margins and operational performance.
8. Exceptional percentage growth should be assessed against the underlying revenue baseline.

### 5.4.9 Business Recommendations

- Investigate severe revenue declines using product-level, regional and customer-level analysis.
- Monitor revenue growth and profitability simultaneously.
- Optimise inventory planning using historical seasonal demand patterns.
- Evaluate discount effectiveness and loss-making transactions.
- Test targeted promotional campaigns during low-demand periods.
- Strengthen customer retention and repeat purchasing strategies.
- Implement growth classification indicators in Power BI.
- Establish quarterly management performance reviews.
- Evaluate the feasibility of future demand forecasting models.

### 5.4.10 Analytical Limitations

- The analysis is based on historical Sample Superstore data from 2014 to 2017.
- Historical growth does not guarantee future performance.
- Growth classification thresholds are project-defined assumptions rather than universal industry benchmarks.
- Monthly YoY comparisons reduce, but do not eliminate, seasonal effects.
- Extreme percentage growth may be influenced by low previous-period values.
- Growth relationships do not independently establish causation.
- The 113 comparable reporting comparisons overlap across different reporting frequencies and are not independent observations.
- One potential duplicate business record was retained during data validation.
- Conventional profit growth percentages were calculated only when the previous-period profit was positive.

### 5.4.11 Conclusion

The growth analysis provides a structured understanding of historical retail business performance through annual, monthly and quarterly comparisons.

The findings support further investigation into product performance, regional demand, customer behaviour, discount effectiveness and profitability.

The analytical outputs will support subsequent SQL business analysis and Power BI dashboard development.

### 5.4.12 Long-Term Growth and CAGR Analysis

The long-term growth analysis compared annual business performance between 2014 and 2017 across three annual growth intervals.

| Performance Indicator | Result |
|---|---:|
| Starting Annual Revenue | $484,247.50 |
| Ending Annual Revenue | $733,215.26 |
| Absolute Revenue Growth | $248,967.76 |
| Total Revenue Growth | 51.41% |
| Revenue CAGR | 14.83% |
| Total Profit Growth | 88.60% |
| Profit CAGR | 23.50% |
| Total Order Growth | 76.10% |
| Total Active Customer Growth | 16.47% |
| Total Quantity Growth | 64.57% |

#### Business Interpretation

- Revenue demonstrated sustained long-term expansion despite an annual decline in 2015.
- Profit growth exceeded revenue growth over the reporting period.
- Order volume and quantity sold increased substantially.
- Order growth exceeded active customer growth, suggesting increased purchasing frequency.
- Customer-level analysis is required to evaluate retention, repeat purchasing and customer acquisition.
- CAGR represents an equivalent compounded annual growth rate rather than the actual growth achieved in each year.

### 5.4.13 Analytical Deliverables

The growth analysis generated the following deliverables:

- Annual revenue, profit and operational growth analysis.
- Monthly MoM and YoY growth analysis.
- Quarterly QoQ and YoY growth analysis.
- Growth performance classification.
- Consolidated management growth report.
- Long-term growth and CAGR analysis.
- SQL-based analytical validation.
- Business insights and actionable recommendations.
- MySQL Workbench visual evidence.

All analytical SQL queries are maintained in `sql/06_advanced_analysis.sql`.

Supporting MySQL screenshots are maintained in `images/mysql/`.

The findings will support subsequent product, regional, customer and profitability analyses and Power BI dashboard development.

### 5.4.14 Final Growth Analysis Verification

A consolidated SQL verification was performed to evaluate the accuracy and consistency of the growth analysis.

#### Analytical Validation Summary

| Validation Category | Checks |
|---|---:|
| Financial Reconciliation | 4 |
| Reporting Periods | 3 |
| Growth Comparison Availability | 8 |
| Growth Direction | 3 |
| Performance Classification | 5 |
| Highest and Lowest Growth | 8 |
| Long-Term Growth and CAGR | 4 |
| Total Validation Checks | 35 |
| Passed Checks | 35 |
| Failed Checks | 0 |
| Final Validation Status | PASS |

#### Deliverable Summary

| Deliverable | Status |
|---|---|
| SQL Analytical Queries | 36 Queries |
| Business Insights Report | Completed |
| Business Recommendations | Completed |
| MySQL Screenshots | 10 Screenshots |
| Required Files | 12 |
| Missing Files | 0 |
| Empty Files | 0 |

#### Technical Skills Demonstrated

- Advanced SQL aggregation
- Common Table Expressions (CTEs)
- SQL window functions
- LAG() and previous-period comparisons
- DENSE_RANK() and ROW_NUMBER()
- Annual, monthly and quarterly growth analysis
- Compound Annual Growth Rate (CAGR)
- CASE-based performance classification
- Conditional aggregation
- Financial reconciliation
- Analytical quality assurance
- Business insights and recommendations

#### Final Conclusion

The growth analysis successfully evaluated historical retail business performance across annual, monthly and quarterly reporting periods.

The analytical outputs provide a foundation for subsequent product category analysis, regional performance analysis, customer segmentation, profitability analysis and Power BI dashboard development.

**Step 5.4 Status: COMPLETED**

## 5.15 Consolidated Business Insights and Recommendations

### Key Business Insights

| Area | Key Finding |
|---|---|
| Revenue | Total revenue reached $2,297,200.86. |
| Profitability | Total profit reached $286,397.02, with a 12.47% profit margin. |
| Sales Growth | Revenue increased by 51.41% between 2014 and 2017. |
| Seasonality | November was the strongest seasonal sales month, while February was the weakest. |
| Product Concentration | 414 products (22.23%) contributed 80.04% of total revenue. |
| Financial Risk | 1,871 sales line items generated negative profit. |
| Customer Base | 793 unique customers generated 5,009 orders. |
| Shipping | Average order-to-dispatch duration was 3.96 days per sales line item. |

### Business Recommendations

1. **Product Prioritisation:** Maintain adequate inventory for high-revenue and profitable products.
2. **Profitability Improvement:** Review pricing and costs of loss-making products.
3. **Discount Optimisation:** Monitor discount levels against profit margins.
4. **Seasonal Planning:** Increase inventory availability before peak sales periods.
5. **Customer Retention:** Develop targeted loyalty programmes for high-value customers.
6. **Regional Strategy:** Investigate underperforming regions and identify growth opportunities.
7. **Operational Efficiency:** Monitor shipping duration and fulfilment performance.
8. **Performance Monitoring:** Develop an interactive Power BI dashboard to track business KPIs.

### Conclusion

The SQL analysis identified key revenue drivers, profitability risks, customer performance patterns and operational improvement opportunities.

The findings will support the development of an interactive Power BI dashboard for data-driven business decision-making.

### Limitations

- The dataset represents historical retail transactions from 2014 to 2017.
- Observed relationships do not necessarily establish causation.
- Recommendations require further business evaluation before implementation.