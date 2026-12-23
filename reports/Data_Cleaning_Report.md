# Retail Sales Performance Analysis
## Phase 3 — Data Cleaning and Quality Assurance Report

**Prepared by:** Nagendra Kumar Pradhan  
**Tool:** Microsoft Excel Power Query  
**Supporting Tool:** Windows PowerShell  
**Dataset:** Sample Superstore Dataset  
**Status:** Completed — PASS

## 1. Objective

The objective of this phase was to transform the raw retail sales dataset into a structured, consistent and validated dataset suitable for MySQL business analysis and Power BI dashboard development.

## 2. Dataset Overview

| Parameter | Details |
|---|---|
| Source | Kaggle Sample Superstore Dataset |
| Raw file | superstore_sales.csv |
| Total transaction records | 9,994 |
| Total columns | 21 |
| Data granularity | Order line item |
| Unique record identifier | row_id |

## 3. Data Cleaning Methodology

### 3.1 Dataset Import

Imported the raw CSV dataset into Microsoft Excel Power Query and created the primary query, q_Retail_Sales.

### 3.2 Data Profiling

Enabled column quality, column distribution and column profiling across the entire dataset.

Identified an unpromoted header row and corrected it, resolving the initial discrepancy of 9,995 rows.

### 3.3 Missing Value Detection

Created a reference query to identify null, empty and whitespace-only values across all columns.

Result: Zero missing values detected.

### 3.4 Duplicate Detection

Validated complete transaction records and Row ID uniqueness.

Result: Zero exact duplicate records and zero repeated Row IDs.

### 3.5 Data Type Correction

Assigned appropriate data types to all 21 columns.

| Data type | Number of columns |
|---|---:|
| Text | 14 |
| Whole Number | 2 |
| Decimal Number | 3 |
| Date | 2 |
| Total | 21 |

Applied the en-US locale for source date interpretation.

Postal codes were assigned the Text data type to preserve identifier formatting.

### 3.6 Column Naming Standardisation

Converted all 21 column names into snake_case format for SQL compatibility.

Examples:

- Row ID → row_id
- Order Date → order_date
- Customer Name → customer_name
- Sub-Category → sub_category

### 3.7 Text Value Cleaning

Applied Text.Trim and Text.Clean functions to all 14 text columns.

Preserved original capitalisation and legitimate identifiers.

Validated product categories, regions, customer segments and shipping modes.

### 3.8 Numerical and Logical Validation

Applied 11 validation rules to assess dataset structure, numerical validity, date consistency and record integrity.

| Validation check | Actual result | Status |
|---|---:|---|
| Total records | 9994 | PASS |
| Total columns | 21 | PASS |
| Invalid Row IDs | 0 | PASS |
| Invalid sales | 0 | PASS |
| Invalid quantity | 0 | PASS |
| Invalid discount | 0 | PASS |
| Invalid shipping dates | 0 | PASS |
| Error records | 0 | PASS |
| Missing values | 0 | PASS |
| Duplicate records | 0 | PASS |
| Repeated Row IDs | 0 | PASS |

All 11 defined validation rules passed.

Negative profit values were retained because they represent legitimate loss-making transactions.

### 3.9 Dataset Export

Exported the cleaned dataset in CSV UTF-8 format.

Standardised exported dates to YYYY-MM-DD format.

Verified the exported dataset using PowerShell.

| Export validation | Result |
|---|---:|
| Total records | 9994 |
| Total columns | 21 |
| Unique Row IDs | 9994 |
| Duplicate Row IDs | 0 |
| Invalid date formats | 0 |
| Final status | PASS |

## 4. Power Query Structure

| Query | Purpose |
|---|---|
| q_Retail_Sales | Main cleaned dataset |
| q_Audit_Missing_Values | Missing value detection |
| q_Audit_Duplicates | Duplicate and identifier validation |
| q_Audit_Data_Validation | Numerical and logical validation |

## 5. Output Deliverables

- data/raw/superstore_sales.csv
- data/processed/Retail_Sales_Data_Cleaning.xlsx
- data/processed/retail_sales_cleaned.csv
- reports/Dataset_Overview.md
- reports/Data_Cleaning_Report.md

## 6. Final Data Quality Summary

| Metric | Result |
|---|---:|
| Original transaction records | 9994 |
| Final transaction records | 9994 |
| Records removed | 0 |
| Record retention | 100% |
| Validation rules passed | 11/11 |
| Validation pass rate | 100% |

## 7. Validation Scope and Limitations

The validation results demonstrate compliance with the defined project rules. They do not establish the accuracy of every original transaction against external business records.

The exported CSV was checked for record counts, column counts, Row ID uniqueness and date formatting.

## 8. Conclusion

The retail sales dataset has been successfully cleaned, standardised and validated. All 9,994 transaction records and 21 columns have been retained.

The cleaned dataset is ready for MySQL database creation, SQL business analysis and Power BI dashboard development.

**Final Phase Status: PASS**