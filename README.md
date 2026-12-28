# Olist E-commerce Data Analysis

## Project Overview

An end-to-end e-commerce data analysis project using the Brazilian E-Commerce Public Dataset by Olist.

This project uses Python for Exploratory Data Analysis (EDA) and MySQL for SQL-based business analysis to understand sales performance, product categories, customer behaviour, payment preferences and delivery operations.

## Business Objectives

- Analyse overall e-commerce sales performance.
- Identify high-performing product categories.
- Understand customer purchasing behaviour.
- Examine payment preferences.
- Evaluate order and delivery performance.
- Analyse seller contributions and freight costs.
- Extract actionable business insights.

## Dataset Overview

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

The project uses nine CSV datasets containing information about customers, orders, order items, payments, reviews, products, sellers, geolocation and product category translations.

The datasets cover multiple aspects of the e-commerce business.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Exploratory Data Analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | SQL-based business analysis |
| Google Colab | Python development environment |

## Project Workflow

### 1. Python – Exploratory Data Analysis

- Loaded and inspected the nine datasets.
- Examined dataset dimensions and data types.
- Checked duplicate records.
- Converted date columns into appropriate datetime formats.
- Investigated missing delivery information.
- Explored sales, products, customers, payments and delivery performance.
- Created visualizations to identify business patterns.

### 2. SQL – Business Analysis

Performed SQL analysis using 15 business questions covering:

- Overall sales performance.
- Revenue by product category.
- Product demand and average pricing.
- Order status distribution.
- Monthly and yearly sales trends.
- Month-over-month revenue growth.
- Seller performance and ranking.
- Average Order Value (AOV).
- Category revenue contribution.
- Freight cost analysis.

**SQL concepts used:**
- SELECT, WHERE and GROUP BY
- Aggregate functions
- ORDER BY and HAVING
- Subqueries and CTEs
- Window functions
- LAG()
- DENSE_RANK()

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
- Some analyses are limited by missing information.
- Profit and operational expenses are not available, so profitability cannot be measured.
- Seller names are unavailable in the SQL analysis.

## Project Files

- `Olist_Sales_Analysis.ipynb` – Python EDA notebook.
- `Olist_SQL_Queries.sql` – SQL business analysis queries.
- `Olist_Project_Documentation.docx` – Business insights, recommendations and limitations.

## Project Status

Python EDA and SQL analysis completed.

Power BI dashboard development is planned as the next stage.
