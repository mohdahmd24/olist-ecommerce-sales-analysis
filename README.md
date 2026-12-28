# Olist E-commerce Sales Analysis

## Project Overview
This project focuses on analysing e-commerce sales data from Olist using MySQL. The objective is to identify sales trends, evaluate product category performance, analyse seller contributions, and understand freight costs through SQL-based analysis.

## Business Objectives
- Analyse overall sales performance.
- Identify top-performing product categories.
- Evaluate product demand and average selling prices.
- Examine order status distribution.
- Analyse monthly and yearly sales trends.
- Identify top-performing sellers.
- Calculate Average Order Value (AOV).
- Evaluate freight costs across product categories.

## Tools & Technologies
- **Database:** MySQL
- **Query Language:** SQL
- **Documentation:** Microsoft Word

## Dataset Overview
The project uses the Olist Brazilian E-commerce dataset.

The analysis is based on a cleaned sales table containing 112,650 records and 11 columns, including order details, product information, seller IDs, prices, freight values, order status, and timestamps.

## SQL Analysis
A total of 15 business questions were explored using SQL concepts such as:

- Data validation and date conversion
- Filtering and aggregation
- GROUP BY and HAVING
- Subqueries and Common Table Expressions (CTEs)
- Window functions
- LAG() and DENSE_RANK()
- Revenue and freight analysis

## Key Business Insights
- Total product revenue reached approximately 13.59 million across 98,666 unique orders.
- Health & Beauty generated the highest category revenue.
- Bed, Bath & Table recorded the highest item sales volume.
- November 2017 was the highest-revenue month.
- The top 10 product categories contributed approximately 62.36% of total product revenue.
- Home Comfort 2 recorded the highest freight-to-product-revenue ratio at 53.97%.

## Business Recommendations
- Prioritise high-revenue product categories.
- Maintain availability in high-demand categories.
- Monitor categories with relatively high freight costs.
- Evaluate seller performance using revenue and order volume.
- Track monthly sales trends.

## Project Limitations
- The dataset covers 2016 to September 2018.
- September 2018 contains incomplete data.
- Customer-level information is unavailable.
- Actual delivery dates are unavailable.
- Profit and operational expenses are not included.
- Seller names are unavailable.

## Project Files
- `Olist_SQL_Queries.sql` – SQL queries used for the analysis.
- `Olist_Project_Documentation.docx` – Business insights, recommendations, and project limitations.

## Project Status
SQL analysis and documentation completed. Power BI dashboard development is the next stage.
