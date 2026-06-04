-- =========================================
-- Sales Intelligence Project - SQL Analysis
-- =========================================

-- 1. Overall Business Performance
SELECT 
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    ROUND(AVG(Profit),2) AS Avg_Profit
FROM sales_dataset;

-- 2. Region-wise Sales & Profit Analysis
SELECT 
    Region,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM sales_dataset
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 3. Sales vs Target Analysis
SELECT 
    Region,
    ROUND(SUM(Sales),2) AS Actual_Sales,
    ROUND(SUM(Sales_Target),2) AS Sales_Target,
    ROUND(SUM(Sales) - SUM(Sales_Target),2) AS Gap
FROM sales_dataset
GROUP BY Region;

-- 4. Top 10 Customers by Revenue
SELECT 
    Customer_ID,
    ROUND(SUM(Sales),2) AS Revenue
FROM sales_dataset
GROUP BY Customer_ID
ORDER BY Revenue DESC
LIMIT 10;

-- 5. Top Selling Products
SELECT 
    Product_Name,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM sales_dataset
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

-- 6. Loss-Making Products
SELECT 
    Product_Name,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM sales_dataset
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

-- 7. Monthly Sales Trend
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    ROUND(SUM(Sales),2) AS Monthly_Sales
FROM sales_dataset
GROUP BY Month
ORDER BY Month;

-- 8. Repeat Customers Analysis
SELECT 
    Customer_ID,
    COUNT(Order_ID) AS Total_Orders
FROM sales_dataset
GROUP BY Customer_ID
HAVING COUNT(Order_ID) > 1
ORDER BY Total_Orders DESC;

-- 9. Product Category Performance
SELECT 
    Product_Category,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM sales_dataset
GROUP BY Product_Category
ORDER BY Total_Sales DESC;

-- 10. Overall Profit Margin Percentage
SELECT 
    ROUND((SUM(Profit) / SUM(Sales)) * 100,2) AS Profit_Margin_Percentage
FROM sales_dataset; 