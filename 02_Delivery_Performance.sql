USE DataCo_SupplyChain;
GO

/*==============================================================
  02. DELIVERY PERFORMANCE ANALYSIS
  Table: dbo.dataset
==============================================================*/

-- 1. Late delivery risk by shipping mode
SELECT
    Shipping_Mode,
    COUNT(*) AS Total_Records,
    SUM(CAST(Late_Delivery_Risk AS INT)) AS Late_Risk_Records,
    ROUND(
        SUM(CAST(Late_Delivery_Risk AS FLOAT)) * 100.0 / COUNT(*),
        2
    ) AS Late_Risk_Percentage
FROM dbo.dataset
GROUP BY Shipping_Mode
ORDER BY Late_Risk_Percentage DESC;

-- 2. Average scheduled and actual shipping days by shipping mode
SELECT
    Shipping_Mode,
    AVG(CAST(Days_for_Shipment_Scheduled AS FLOAT)) AS Avg_Scheduled_Days,
    AVG(CAST(Days_for_Shipping_Real AS FLOAT)) AS Avg_Actual_Days,
    AVG(
        CAST(Days_for_Shipping_Real AS FLOAT)
        - CAST(Days_for_Shipment_Scheduled AS FLOAT)
    ) AS Avg_Delay_Days
FROM dbo.dataset
GROUP BY Shipping_Mode
ORDER BY Avg_Delay_Days DESC;

-- 3. Actual delivery status: Late, On Time, or Early
SELECT
    CASE
        WHEN Days_for_Shipping_Real > Days_for_Shipment_Scheduled THEN 'Late'
        WHEN Days_for_Shipping_Real = Days_for_Shipment_Scheduled THEN 'On Time'
        ELSE 'Early'
    END AS Actual_Delivery_Status,
    COUNT(*) AS Total_Records,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS Percentage
FROM dbo.dataset
GROUP BY
    CASE
        WHEN Days_for_Shipping_Real > Days_for_Shipment_Scheduled THEN 'Late'
        WHEN Days_for_Shipping_Real = Days_for_Shipment_Scheduled THEN 'On Time'
        ELSE 'Early'
    END
ORDER BY Total_Records DESC;

-- 4. Actual late-shipping rate by order region
SELECT
    Order_Region,
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN Days_for_Shipping_Real > Days_for_Shipment_Scheduled THEN 1
            ELSE 0
        END
    ) AS Late_Records,
    ROUND(
        SUM(
            CASE
                WHEN Days_for_Shipping_Real > Days_for_Shipment_Scheduled THEN 1.0
                ELSE 0.0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Actual_Late_Shipping_Percentage
FROM dbo.dataset
GROUP BY Order_Region
ORDER BY Actual_Late_Shipping_Percentage DESC;
