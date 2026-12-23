# Retail Sales Performance Analysis
## Database Schema Design

**Author:** Nagendra Kumar Pradhan  
**Database Management System:** MySQL  
**Database:** retail_sales_db  
**Table:** retail_sales

## 1. Objective

Design a structured transactional database schema for retail sales analysis, business intelligence reporting and dashboard development.

## 2. Database Architecture

The database uses a single transactional table containing 9,994 order line items and 21 attributes.

## 3. Table Schema

| Column | Data Type | Constraint |
|---|---|---|
| row_id | INT | PRIMARY KEY, NOT NULL |
| order_id | VARCHAR(30) | NOT NULL |
| order_date | DATE | NOT NULL |
| ship_date | DATE | NOT NULL |
| ship_mode | VARCHAR(30) | NOT NULL |
| customer_id | VARCHAR(30) | NOT NULL |
| customer_name | VARCHAR(150) | NOT NULL |
| segment | VARCHAR(30) | NOT NULL |
| country | VARCHAR(100) | NOT NULL |
| city | VARCHAR(100) | NOT NULL |
| state | VARCHAR(100) | NOT NULL |
| postal_code | VARCHAR(20) | NOT NULL |
| region | VARCHAR(30) | NOT NULL |
| product_id | VARCHAR(50) | NOT NULL |
| category | VARCHAR(50) | NOT NULL |
| sub_category | VARCHAR(50) | NOT NULL |
| product_name | VARCHAR(500) | NOT NULL |
| sales | DECIMAL(12,4) | NOT NULL |
| quantity | INT | NOT NULL |
| discount | DECIMAL(5,4) | NOT NULL |
| profit | DECIMAL(12,4) | NOT NULL |

## 4. Primary Key

The row_id column uniquely identifies each transaction line item.

Order IDs, customer IDs and product IDs may appear multiple times.

## 5. Data Integrity Rules

- Row ID must be positive and unique.
- Sales must be non-negative.
- Quantity must be positive.
- Discount must range between 0 and 1.
- Shipping date must not precede the order date.
- All columns must contain non-null values.
- Negative profit values are permitted.

## 6. Design Decisions

- DECIMAL is used for precise financial calculations.
- DATE is used for chronological analysis.
- Postal codes are stored as text to preserve identifier formatting.
- VARCHAR is used for variable-length textual attributes.
- The database uses utf8mb4 character encoding.
- A single transactional table is selected to simplify the mini-project architecture.

## 7. Conclusion

The proposed schema provides a structured foundation for MySQL data import, SQL business analysis and Power BI reporting. Schema compatibility must be verified before physical table creation.