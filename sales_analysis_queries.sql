-- 1. Overall Business KPIs
SELECT 
    COUNT(*) AS total_records,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100, 2) AS overall_profit_margin_pct
FROM Superstore_Excel_Analysis;


-- 2. Sales and Profit by Region and Category
SELECT 
    Region,
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM Superstore_Excel_Analysis sea 
GROUP BY Region, Category 
ORDER BY Region, total_sales DESC;

-- 3. Loss-Making Sub-Categories
SELECT
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount) * 100, 1) AS avg_discount_pct
FROM Superstore_Excel_Analysis sea 
GROUP BY "Sub-Category" 
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;

-- 4. Performance by Discount Tier
SELECT 
    "Discount Tier",
    COUNT(*) AS line_items,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM Superstore_Excel_Analysis sea 
GROUP BY "Discount Tier"
ORDER BY total_profit DESC;

-- 5. Top 5 States by Revenue
SELECT 
    State,
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM Superstore_Excel_Analysis sea 
GROUP BY State, Region 
ORDER BY total_sales DESC 
LIMIT 5;


