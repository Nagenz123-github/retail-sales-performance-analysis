# SQL Data Validation Report

## 1. Project Information

- **Project:** Retail Sales Performance Analysis
- **Dataset:** Sample Superstore
- **Database:** retail_sales_db
- **Table:** retail_sales
- **Database Management System:** MySQL
- **Author:** Nagendra Kumar Pradhan
- **Project Phase:** Phase 4 — MySQL Database Development
- **Validation Status:** Passed with documented observation

## 2. Dataset Overview

| Metric | Value |
|---|---:|
| Total records | 9,994 |
| Total columns | 21 |
| Unique Row IDs | 9,994 |
| Unique orders | 5,009 |
| Unique customers | 793 |
| Unique product IDs | 1,862 |
| Product categories | 3 |
| Product subcategories | 17 |
| Geographical regions | 4 |
| Dataset period | 2014–2017 |

## 3. Data Quality Assessment

| Validation area | Result | Status |
|---|---|---|
| Dataset structure | 21 columns verified | PASS |
| Missing values | 0 | PASS |
| Duplicate Row IDs | 0 | PASS |
| Potential duplicate business records | 1 | OBSERVATION |
| Invalid sales | 0 | PASS |
| Invalid quantity | 0 | PASS |
| Invalid discount | 0 | PASS |
| Missing profit | 0 | PASS |
| Invalid shipping dates | 0 | PASS |
| Negative shipping duration | 0 | PASS |
| Invalid categorical values | 0 | PASS |
| Product hierarchy | Verified | PASS |
| Financial reconciliation | All eight reported metrics matched | PASS |

## 4. Financial Data Reconciliation

| Metric | Cleaned CSV | MySQL | Difference |
|---|---:|---:|---:|
| Total records | 9994 | 9994 | 0 |
| Total orders | 5009 | 5009 | 0 |
| Total sales | 2297200.8603 | 2297200.8603 | 0 |
| Total profit | 286397.0217 | 286397.0217 | 0 |
| Total quantity | 37873 | 37873 | 0 |
| Sum of discount rates | 1561.09 | 1561.09 | 0 |

Average discount and profit margin formulas were subsequently rechecked.

The aggregate reconciliation results indicate that the selected financial totals were preserved during the migration from CSV to MySQL.

## 5. Date and Logical Validation

| Metric | Value |
|---|---:|
| Minimum shipping duration | 0 days |
| Maximum shipping duration | 7 days |
| Average shipping duration | 3.96 days |
| Same-day shipping records | 519 |
| Invalid shipping dates | 0 |

## 6. Profit Distribution

| Classification | Records |
|---|---:|
| Profitable records | 8058 |
| Loss-making records | 1871 |
| Break-even records | 65 |
| Total records | 9994 |

Negative profit values are valid business observations and have been retained for subsequent profitability analysis.

## 7. Data Quality Observation

One potential duplicate business record was identified when comparing all business attributes excluding Row ID.

Both records have distinct Row IDs. As the underlying business event could not be independently confirmed, the records were retained to preserve source data integrity.

No records were deleted during SQL validation.

## 8. Consolidated Validation Results

| Metric | Result |
|---|---:|
| Total selected validation checks | 20 |
| Passed checks | 20 |
| Failed checks | 0 |
| Validation success rate | 100% |
| Outstanding data quality observations | 1 |

## 9. Validation Methodology

The following SQL techniques were used:

- COUNT and COUNT DISTINCT
- SUM, AVG, MIN and MAX
- GROUP BY and HAVING
- CASE WHEN
- Common Table Expressions
- UNION ALL
- DATEDIFF
- Numerical and categorical business rule validation
- Financial aggregate reconciliation

## 10. Conclusion

The imported retail sales dataset successfully passed all 20 consolidated SQL validation checks. Record counts, numerical business rules, categorical attributes, chronological consistency and selected financial totals were verified.

One potential duplicate business record remains a documented observation.

The dataset is considered suitable for subsequent SQL business analysis, subject to this documented limitation.

**Final Status: PASSED WITH OBSERVATION**