USE DataCo_SupplyChain;
GO

/*==============================================================
  03. PRODUCT & PROFITABILITY ANALYSIS
  Table: dbo.dataset
==============================================================*/

-- 1. Sales and profit by product category
SELECT
    Category_Name,
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    AVG(Order_Profit_Per_Order) AS Avg_Profit_Per_Record
FROM dbo.dataset
GROUP BY Category_Name
ORDER BY Total_Sales DESC;

-- 2. Profit margin by product category
SELECT
    Category_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    ROUND(
        SUM(Order_Profit_Per_Order) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS Profit_Margin_Percentage
FROM dbo.dataset
GROUP BY Category_Name
ORDER BY Profit_Margin_Percentage DESC;

-- 3. Top 10 products by sales
SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    SUM(Order_Item_Quantity) AS Total_Quantity
FROM dbo.dataset
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

-- 4. Products with negative overall profit
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    SUM(Order_Item_Quantity) AS Total_Quantity
FROM dbo.dataset
GROUP BY Product_Name
HAVING SUM(Order_Profit_Per_Order) < 0
ORDER BY Total_Profit ASC;
