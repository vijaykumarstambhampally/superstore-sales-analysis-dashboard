-- 02_business_queries.sql

SELECT *
FROM superstore
LIMIT 10;

-- Q1. PRODUCTS: which product generates maximum revenue?

-- 1.1 top 10 products by sales
SELECT product_name, SUM(sales) AS total_sales, SUM(profit) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 1.2 Top 10 products by profit
SELECT product_name, ROUND(SUM(profit),2) AS total_profit, 
ROUND(SUM(sales),2) AS total_sales, 
ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 1) AS margin_pct
FROM superstore
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 1.3 Top 10 products by quantity sold
SELECT product_name, SUM(quantity) AS total_quantity_sold,
SUM(sales) AS total_sales, SUM(profit) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_quantity_sold DESC, total_sales DESC
LIMIT 10;

-- 1.4 Sales and profit by category and sub-category
SELECT category, sub_category, SUM(sales) AS total_sales, SUM(profit) AS total_profit
FROM superstore
GROUP BY category, sub_category
ORDER BY category, total_sales DESC;

-- Q2. REGIONS: Which region performs best?

-- 2.1 Sales, profit and margin % by region
SELECT region, SUM(sales) AS total_sales,
SUM(profit) AS total_profit,
ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY region 
ORDER BY total_sales DESC;

-- 2.2 Top 10 states by sales
SELECT state, ROUND(SUM(sales), 2) AS total_sales, ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- 2.3 Bottom 5 states by profit
SELECT state, ROUND(SUM(profit), 2) AS total_profit,
ROUND(SUM(sales), 2) AS total_sales,
ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 1) AS margin_pct
FROM superstore
GROUP BY state
ORDER BY total_profit
LIMIT 5;

-- Q3. SEGMENTS: Which customer segments are most profitable?

-- 3.1 Sales, profit, margin %, unique customers by segment
SELECT segment, SUM(sales) AS total_sales, SUM(profit) AS total_profit,
ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 1) AS margin_pct,
COUNT(DISTINCT customer_id) AS unique_customers,
ROUND(SUM(profit) / COUNT(DISTINCT customer_id), 2) AS profit_per_customer
FROM superstore
GROUP BY segment
ORDER BY total_profit DESC;

-- 3.2 Average order value by segment
SELECT segment, COUNT(DISTINCT order_id) AS total_orders,
ROUND(SUM(profit) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM superstore
GROUP BY segment
ORDER BY avg_order_value DESC;

-- 3.3 Segment by category
SELECT segment, category, 
SUM(sales) AS total_sales,
SUM(profit) AS total_profit,
ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS margin_pct
FROM superstore
GROUP BY segment, category
ORDER BY segment, total_sales DESC;

-- Q4. TRENDS: Monthly sales trends

-- 4.1 Monthly sales
SELECT `year_month`,
ROUND(SUM(sales), 2) AS monthly_sales,
ROUND(SUM(profit), 2) AS monthly_profit,
COUNT(DISTINCT order_id) AS orders
FROM superstore
GROUP BY `year_month`
ORDER BY `year_month`;

-- 4.2 Sales and profit by year
SELECT order_year, ROUND(SUM(sales), 2) AS yearly_sales, 
ROUND(SUM(profit), 2) AS yearly_profit, ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS margin_pct
FROM superstore
GROUP BY order_year
ORDER BY order_year;

-- 4.3 Sales by calendar month across all years
SELECT order_month, month_name,
ROUND(SUM(sales), 1) AS monthly_sales,
ROUND(SUM(profit), 1) AS monthly_profit,
ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS margin_pct
FROM superstore
GROUP BY order_month, month_name
ORDER BY order_month;

-- 4.4 Best and worst month by sales
-- 4.a Best month
SELECT 'Best month' AS label,
`year_month`,
ROUND(SUM(sales), 2)  AS monthly_sales,
ROUND(SUM(profit), 2) AS monthly_profit
FROM superstore
GROUP BY `year_month`
ORDER BY monthly_sales DESC
LIMIT 1;
-- 4.b Worst month
SELECT 'worst month' AS label,
`year_month`,
ROUND(SUM(sales), 2)  AS monthly_sales,
ROUND(SUM(profit), 2) AS monthly_profit
FROM superstore
GROUP BY `year_month`
ORDER BY monthly_sales ASC
LIMIT 1;

-- Profit by discount band
SELECT CASE
	WHEN discount = 0    THEN '1. No discount'
	WHEN discount <= 0.20 THEN '2. Low (1-20%)'
	WHEN discount <= 0.40 THEN '3. Medium (21-40%)'
	ELSE '4. High (>40%)'
	END AS discount_band,
COUNT(*) AS order_lines,
ROUND(SUM(sales), 2)  AS total_sales,
ROUND(SUM(profit), 2) AS total_profit,
ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS margin_pct
FROM superstore
GROUP BY discount_band
ORDER BY discount_band;
