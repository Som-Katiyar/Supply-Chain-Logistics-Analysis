USE DataCo_SupplyChain;
GO

/*==============================================================
  06. EXECUTIVE KPI SUMMARY
  Table: dbo.dataset
==============================================================*/

SELECT
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    COUNT(*) AS Total_Order_Items,
    SUM(Order_Item_Quantity) AS Total_Quantity,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Order_Profit_Per_Order), 2) AS Total_Profit,
    ROUND(
        SUM(Order_Profit_Per_Order) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS Overall_Profit_Margin_Percentage,
    ROUND(
        SUM(CAST(Late_Delivery_Risk AS FLOAT)) * 100.0 / COUNT(*),
        2
    ) AS Late_Delivery_Risk_Percentage,
    ROUND(
        SUM(
            CASE
                WHEN Days_for_Shipping_Real > Days_for_Shipment_Scheduled
                THEN 1.0
                ELSE 0.0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Actual_Late_Shipping_Percentage
FROM dbo.dataset;
