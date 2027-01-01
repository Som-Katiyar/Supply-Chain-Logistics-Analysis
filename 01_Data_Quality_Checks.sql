USE DataCo_SupplyChain;
GO

/*==============================================================
  01. DATA QUALITY CHECKS
  Table: dbo.dataset
==============================================================*/

-- 1. Inspect table structure
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'dataset'
ORDER BY ORDINAL_POSITION;

-- 2. Check total rows and unique Order Item IDs
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Order_Item_Id) AS Unique_Order_Item_IDs
FROM dbo.dataset;

-- 3. Check duplicate Order Item IDs (expected: no rows)
SELECT
    Order_Item_Id,
    COUNT(*) AS Duplicate_Count
FROM dbo.dataset
GROUP BY Order_Item_Id
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

-- 4. Check NULL values in key analytical columns
SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Order_Item_Id IS NULL THEN 1 ELSE 0 END) AS Null_Order_Item_ID,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Null_Sales,
    SUM(CASE WHEN Order_Profit_Per_Order IS NULL THEN 1 ELSE 0 END) AS Null_Profit,
    SUM(CASE WHEN Order_Status IS NULL THEN 1 ELSE 0 END) AS Null_Order_Status,
    SUM(CASE WHEN Shipping_Mode IS NULL THEN 1 ELSE 0 END) AS Null_Shipping_Mode,
    SUM(CASE WHEN Order_Region IS NULL THEN 1 ELSE 0 END) AS Null_Order_Region,
    SUM(CASE WHEN Product_Description IS NULL THEN 1 ELSE 0 END) AS Null_Product_Description
FROM dbo.dataset;

-- 5. Check Order ID frequency (multiple items can belong to one order)
SELECT
    Order_Id,
    COUNT(*) AS Order_Item_Count
FROM dbo.dataset
GROUP BY Order_Id
ORDER BY Order_Item_Count DESC;

-- 6. Order status distribution
SELECT
    Order_Status,
    COUNT(*) AS Total_Order_Items
FROM dbo.dataset
GROUP BY Order_Status
ORDER BY Total_Order_Items DESC;

-- 7. Shipping mode distribution
SELECT
    Shipping_Mode,
    COUNT(*) AS Total_Order_Items
FROM dbo.dataset
GROUP BY Shipping_Mode
ORDER BY Total_Order_Items DESC;

-- 8. Order region distribution
SELECT
    Order_Region,
    COUNT(*) AS Total_Order_Items
FROM dbo.dataset
GROUP BY Order_Region
ORDER BY Total_Order_Items DESC;

-- 9. Sales and profit range checks
SELECT
    MIN(Sales) AS Minimum_Sales,
    MAX(Sales) AS Maximum_Sales,
    AVG(Sales) AS Average_Sales,
    MIN(Order_Profit_Per_Order) AS Minimum_Profit,
    MAX(Order_Profit_Per_Order) AS Maximum_Profit,
    AVG(Order_Profit_Per_Order) AS Average_Profit
FROM dbo.dataset;

-- 10. Profit, loss, and break-even record distribution
SELECT
    CASE
        WHEN Order_Profit_Per_Order < 0 THEN 'Loss'
        WHEN Order_Profit_Per_Order = 0 THEN 'Break Even'
        ELSE 'Profit'
    END AS Profit_Status,
    COUNT(*) AS Total_Order_Items
FROM dbo.dataset
GROUP BY
    CASE
        WHEN Order_Profit_Per_Order < 0 THEN 'Loss'
        WHEN Order_Profit_Per_Order = 0 THEN 'Break Even'
        ELSE 'Profit'
    END
ORDER BY Total_Order_Items DESC;
