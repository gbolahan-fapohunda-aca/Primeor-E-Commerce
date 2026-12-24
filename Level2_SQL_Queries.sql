-- ============================================================
-- LEVEL 2: SQL ANALYSIS  |  Table: sales_data  |  DB Browser for SQLite
-- Run ONE query at a time: click inside it, then press Ctrl+E (Execute current line)
-- or select it and press Ctrl+Return.
-- ============================================================

-- STEP 0 (run once after import): turn blank profits into proper NULLs
UPDATE sales_data SET profit = NULL WHERE profit = '';

-- Check import: should return 51271
SELECT COUNT(*) AS total_rows FROM sales_data;

-- 1. Top 10 profitable products
SELECT product_name, ROUND(SUM(profit), 2) AS total_profit
FROM sales_data
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 2. Top 10 customers by sales
SELECT customer_name, ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
WHERE customer_name <> 'Unknown'
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Region-wise total sales
SELECT region, ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

-- 4. Category-wise average profit
SELECT category, ROUND(AVG(profit), 2) AS avg_profit
FROM sales_data
GROUP BY category
ORDER BY avg_profit DESC;

-- 5. Highest discount category (average discount per category, in %)
SELECT category, ROUND(AVG(discount) * 100, 2) AS avg_discount_pct
FROM sales_data
GROUP BY category
ORDER BY avg_discount_pct DESC;

-- 6a. Orders with negative profit (full list)
SELECT order_id, order_date, customer_name, product_name, sales, discount, profit
FROM sales_data
WHERE profit < 0
ORDER BY profit ASC;

-- 6b. Count of loss-making lines and orders
SELECT COUNT(*) AS loss_lines, COUNT(DISTINCT order_id) AS loss_orders
FROM sales_data
WHERE profit < 0;

-- 7. Monthly sales trend
SELECT order_month, ROUND(SUM(sales), 2) AS total_sales
FROM sales_data
GROUP BY order_month
ORDER BY order_month;

-- 8. Market-wise revenue analysis
SELECT market,
       ROUND(SUM(sales), 2)  AS revenue,
       ROUND(SUM(profit), 2) AS profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS margin_pct
FROM sales_data
GROUP BY market
ORDER BY revenue DESC;

-- 9. Top-performing sub-categories (ranked by profit)
SELECT sub_category,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales_data
GROUP BY sub_category
ORDER BY total_profit DESC;

-- 10. Ship mode usage analysis
SELECT ship_mode,
       COUNT(*) AS times_used,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales_data), 1) AS pct_of_lines,
       ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost
FROM sales_data
GROUP BY ship_mode
ORDER BY times_used DESC;
