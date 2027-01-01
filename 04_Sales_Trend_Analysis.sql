USE DataCo_SupplyChain;
GO

/*==============================================================
  04. SALES TREND ANALYSIS
  Table: dbo.dataset
==============================================================*/

-- 1. Monthly sales, orders, and profit trend
SELECT
    YEAR(Order_Date_DateOrders) AS Order_Year,
    MONTH(Order_Date_DateOrders) AS Order_Month,
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    SUM(Order_Profit_Per_Order) AS Total_Profit
FROM dbo.dataset
GROUP BY
    YEAR(Order_Date_DateOrders),
    MONTH(Order_Date_DateOrders)
ORDER BY Order_Year, Order_Month;

-- 2. Monthly sales and orders by order status (Oct 2017-Jan 2018)
SELECT
    YEAR(Order_Date_DateOrders) AS Order_Year,
    MONTH(Order_Date_DateOrders) AS Order_Month,
    Order_Status,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    SUM(Sales) AS Total_Sales
FROM dbo.dataset
WHERE Order_Date_DateOrders >= '2017-10-01'
  AND Order_Date_DateOrders < '2018-02-01'
GROUP BY
    YEAR(Order_Date_DateOrders),
    MONTH(Order_Date_DateOrders),
    Order_Status
ORDER BY Order_Year, Order_Month, Total_Sales DESC;

-- 3. Monthly sales, order items, quantity, and average sales per order
SELECT
    YEAR(Order_Date_DateOrders) AS Order_Year,
    MONTH(Order_Date_DateOrders) AS Order_Month,
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    COUNT(*) AS Total_Order_Items,
    SUM(Order_Item_Quantity) AS Total_Quantity,
    ROUND(
        SUM(Sales) / NULLIF(COUNT(DISTINCT Order_Id), 0),
        2
    ) AS Average_Sales_Per_Order
FROM dbo.dataset
WHERE Order_Date_DateOrders >= '2017-10-01'
  AND Order_Date_DateOrders < '2018-02-01'
GROUP BY
    YEAR(Order_Date_DateOrders),
    MONTH(Order_Date_DateOrders)
ORDER BY Order_Year, Order_Month;

-- 4. Average quantity per order by month (Oct 2017-Jan 2018)
SELECT
    YEAR(Order_Date_DateOrders) AS Order_Year,
    MONTH(Order_Date_DateOrders) AS Order_Month,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    SUM(Order_Item_Quantity) AS Total_Quantity,
    ROUND(
        CAST(SUM(Order_Item_Quantity) AS FLOAT)
        / NULLIF(COUNT(DISTINCT Order_Id), 0),
        2
    ) AS Avg_Quantity_Per_Order
FROM dbo.dataset
WHERE Order_Date_DateOrders >= '2017-10-01'
  AND Order_Date_DateOrders < '2018-02-01'
GROUP BY
    YEAR(Order_Date_DateOrders),
    MONTH(Order_Date_DateOrders)
ORDER BY Order_Year, Order_Month;
