-- =====================================================================
-- Retail Data Analytics Project: Superstore SQL Analysis
-- Database: SQLite (DB Browser for SQLite)
-- Tables: superstore_orders, superstore_returns
-- =====================================================================

-- Query 1: Sales and Profit by Sub-Category
-- Purpose: Identify top revenue drivers and unprofitable product lines.
SELECT 
    Category,
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore_orders
GROUP BY Category, "Sub-Category"
ORDER BY Total_Profit ASC;


-- Query 2: Return Patterns by Region, Category, and Segment
-- Purpose: Identify which regions, categories, and customer segments drive the most returns.
SELECT 
    superstore_orders.Region,
    superstore_orders.Category,
    superstore_orders.Segment,
    COUNT(superstore_returns."Order ID") AS Total_Returns
FROM superstore_orders
LEFT JOIN superstore_returns 
    ON superstore_orders."Order ID" = superstore_returns."Order ID"
GROUP BY 
    superstore_orders.Region, 
    superstore_orders.Category, 
    superstore_orders.Segment
ORDER BY Total_Returns DESC;


-- Query 3: Average Discount vs. Average Profit by Sub-Category
-- Purpose: Evaluate the relationship between heavy discounting and negative profitability.
SELECT 
    Category,
    "Sub-Category",
    ROUND(AVG(Discount) * 100, 2) AS Avg_Discount_Pct,
    ROUND(AVG(Profit), 2) AS Avg_Profit
FROM superstore_orders
GROUP BY Category, "Sub-Category"
ORDER BY Avg_Discount_Pct DESC;
