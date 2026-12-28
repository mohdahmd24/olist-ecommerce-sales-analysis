CREATE DATABASE olist_ecommerce;
USE olist_ecommerce;
SELECT COUNT(*) AS total_records
FROM sales_data;
SELECT
    shipping_limit_date,
    order_purchase_timestamp
FROM sales_data
LIMIT 10;

SELECT
    COUNT(*) AS total_records,
    SUM(shipping_limit_date IS NOT NULL
        AND STR_TO_DATE(shipping_limit_date, '%Y-%m-%d %H:%i:%s') IS NULL)
        AS invalid_shipping_dates,
    SUM(order_purchase_timestamp IS NOT NULL
        AND STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s') IS NULL)
        AS invalid_purchase_dates
FROM sales_data;

CREATE TABLE sales_data_backup AS
SELECT *
FROM sales_data;

ALTER TABLE sales_data
MODIFY COLUMN shipping_limit_date DATETIME NULL,
MODIFY COLUMN order_purchase_timestamp DATETIME NULL;

DESCRIBE sales_data;

-- Q1 What is the overall sales performance of the business?
SELECT
    SUM(price) AS total_product_revenue,
    SUM(freight_value) AS total_freight,
    SUM(price + freight_value) AS total_revenue,
    AVG(price) AS average_product_price,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data;

-- Q2 Which 10 product categories generate the highest revenue?
SELECT
    product_category_name_english,
    SUM(price) AS total_revenue
FROM sales_data
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

-- Q3 Which 10 product categories have the highest number of items sold?
SELECT
    product_category_name_english,
    COUNT(order_item_id) AS total_items_sold
FROM sales_data
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY total_items_sold DESC
LIMIT 10;

-- Q4 What is the average product price across different product categories?
SELECT
    product_category_name_english,
    ROUND(AVG(price), 2) AS average_product_price
FROM sales_data
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY average_product_price DESC
LIMIT 10;

-- Q5 How many orders fall under each order status?
SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(price), 2) AS total_product_value
FROM sales_data
WHERE order_status IS NOT NULL
GROUP BY order_status
ORDER BY total_orders DESC;

-- Q6 How does product revenue change from month to month?
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS sales_month,
    ROUND(SUM(price), 2) AS monthly_revenue
FROM sales_data
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY sales_month;

-- Q7 How much product revenue did the business generate each year?
SELECT
    YEAR(order_purchase_timestamp) AS sales_year,
    ROUND(SUM(price), 2) AS yearly_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY sales_year;

-- Q8 Which month generated the highest product revenue in the entire dataset?
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS sales_month,
    ROUND(SUM(price), 2) AS monthly_revenue
FROM sales_data
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY monthly_revenue DESC
LIMIT 1;

-- Q9 How does monthly revenue change compared with the previous month?
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS sales_month,
        SUM(price) AS monthly_revenue
    FROM sales_data
    WHERE order_purchase_timestamp IS NOT NULL
    GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
),
monthly_comparison AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(monthly_revenue - previous_month_revenue, 2) AS revenue_difference,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100, 2
    ) AS growth_percentage
FROM monthly_comparison
ORDER BY sales_month;

-- Q10 Which 10 sellers generate the highest product revenue?
SELECT
    seller_id,
    ROUND(SUM(price), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
WHERE seller_id IS NOT NULL
GROUP BY seller_id
ORDER BY SUM(price) DESC
LIMIT 10;

-- Q11 What is the average order value?
SELECT
    ROUND(AVG(order_value), 2) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(price) AS order_value
    FROM sales_data
    GROUP BY order_id
) AS order_summary;

-- Q12 What percentage of total product revenue does each product category contribute?
WITH category_revenue AS (
    SELECT
        product_category_name_english,
        SUM(price) AS total_revenue
    FROM sales_data
    WHERE product_category_name_english IS NOT NULL
    GROUP BY product_category_name_english
)
SELECT
    product_category_name_english,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(
        total_revenue / SUM(total_revenue) OVER () * 100,
        2
    ) AS revenue_percentage
FROM category_revenue
ORDER BY total_revenue DESC
LIMIT 10;

-- Q13 Which product categories generate revenue higher than the average revenue across all product categories?
WITH category_revenue AS (
    SELECT
        product_category_name_english,
        SUM(price) AS total_revenue
    FROM sales_data
    WHERE product_category_name_english IS NOT NULL
    GROUP BY product_category_name_english
),
average_revenue AS (
    SELECT
        AVG(total_revenue) AS avg_category_revenue
    FROM category_revenue
)
SELECT
    cr.product_category_name_english,
    ROUND(cr.total_revenue, 2) AS total_revenue,
    ROUND(ar.avg_category_revenue, 2) AS average_category_revenue
FROM category_revenue cr
CROSS JOIN average_revenue ar
WHERE cr.total_revenue > ar.avg_category_revenue
ORDER BY cr.total_revenue DESC;

-- Q14 How do sellers rank against each other based on their total product revenue?
WITH seller_revenue AS (
    SELECT
        seller_id,
        SUM(price) AS total_revenue
    FROM sales_data
    WHERE seller_id IS NOT NULL
    GROUP BY seller_id
)
SELECT
    seller_id,
    ROUND(total_revenue, 2) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS seller_rank
FROM seller_revenue
ORDER BY seller_rank
LIMIT 10;
    
-- Q15 Which product categories have the highest freight costs relative to product revenue?
    SELECT
    product_category_name_english,
    ROUND(SUM(price), 2) AS total_product_revenue,
    ROUND(SUM(freight_value), 2) AS total_freight,
    ROUND(
        SUM(freight_value) / NULLIF(SUM(price), 0) * 100,
        2
    ) AS freight_percentage
FROM sales_data
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
ORDER BY freight_percentage DESC
LIMIT 10;

