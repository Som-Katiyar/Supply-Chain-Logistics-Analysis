USE DataCo_SupplyChain;
GO

/*==============================================================
  05. CUSTOMER & MARKET ANALYSIS
  Table: dbo.dataset
==============================================================*/

-- 1. Sales and profit by customer segment
SELECT
    Customer_Segment,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    AVG(Sales) AS Avg_Sales_Per_Order_Item
FROM dbo.dataset
GROUP BY Customer_Segment
ORDER BY Total_Sales DESC;

-- 2. Sales, profit, and margin by market
SELECT
    Market,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    ROUND(
        SUM(Order_Profit_Per_Order) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS Profit_Margin_Percentage
FROM dbo.dataset
GROUP BY Market
ORDER BY Total_Sales DESC;

-- 3. Sales and profitability by shipping mode
SELECT
    Shipping_Mode,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    ROUND(
        SUM(Order_Profit_Per_Order) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS Profit_Margin_Percentage
FROM dbo.dataset
GROUP BY Shipping_Mode
ORDER BY Total_Profit DESC;
