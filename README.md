# Supply Chain & Logistics Performance Analysis

## Project Overview

This project analyzes supply chain and logistics operations using the DataCo Smart Supply Chain dataset. The objective is to identify delivery performance issues, evaluate product profitability, understand sales trends, and uncover business insights that can support data-driven decision-making.

Using SQL Server and Power BI, I explored 180,519 records to understand the relationship between sales, profitability, shipping performance, customer segments, and geographical markets.

## Business Objectives

- Analyze overall sales, profit, and profit margin.
- Identify late delivery patterns across shipping modes and regions.
- Evaluate product and category-level profitability.
- Analyze monthly sales and profit trends.
- Compare business performance across customer segments and markets.
- Identify opportunities to improve logistics and profitability.

## Tools & Technologies

- **SQL Server (SSMS):** Data cleaning, validation, querying, and analysis.
- **Power BI:** Interactive dashboards, DAX measures, and data visualization.
- **DAX:** KPI calculations and performance metrics.
- **GitHub:** Project documentation and SQL query management.

## Dataset Information

**Dataset:** DataCo Smart Supply Chain for Big Data Analysis

- Total records: 180,519
- Unique orders: 65,752
- Source: [DataCo Smart Supply Chain Dataset – Mendeley Data](https://data.mendeley.com/datasets/8gx2fvg2k6/5)
- Alternative source: [Kaggle Dataset](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis)

The dataset contains information about orders, customers, products, sales, profits, shipping modes, delivery dates, and geographical markets.

## Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Total Sales | 36.78M |
| Total Profit | 3.97M |
| Overall Profit Margin | 10.79% |
| Total Orders | 65,752 |
| Late Delivery Risk | 54.83% |
| Actual Late Shipping Rate | 57.28% |

*Note: Late Delivery Risk is the dataset's risk flag, while Actual Late Shipping Rate is calculated by comparing actual shipping days with scheduled shipping days.*

## Analysis & Key Business Insights

### 1. Delivery Performance

- Approximately 57.28% of order-item records were shipped later than their scheduled shipping duration.
- First Class shipping had the highest late-delivery risk flag at 95.32%.
- Standard Class had the lowest late-delivery risk flag at 38.07%.
- Central Africa recorded the highest actual late-shipping rate at approximately 60.70%.
- Western Europe had a high late-shipping rate of 58.52% and a larger volume of late shipments.

**Business Recommendation:** Review First Class shipping operations and investigate regional delivery bottlenecks. Prioritize regions with both high delay rates and high shipment volumes.

### 2. Product & Profitability Analysis

- Fishing generated the highest category sales, approximately 6.93M, and profit of approximately 756K.
- Golf Bags & Carts recorded the highest category profit margin at approximately 17.46%.
- Strength Training had a comparatively low profit margin of approximately 0.61%.
- Three products recorded negative overall profit in the product-level analysis.

**Business Recommendation:** Focus on high-margin product categories and investigate pricing, discounting, and cost structures for low-margin and loss-making products.

### 3. Sales Trend Analysis

- September 2017 recorded the highest monthly sales, approximately 1.14M.
- Sales declined significantly between October 2017 and January 2018.
- Monthly order volume remained relatively stable during this period, while average sales per unit declined.
- The decline occurred across multiple order statuses, not only cancelled orders.

**Business Recommendation:** Investigate changes in product mix, selling prices, discounts, and order composition to understand the decline in sales despite relatively stable order volume.

### 4. Customer & Market Analysis

- Consumer segment generated the highest sales, approximately 19.10M.
- Europe generated approximately 10.87M in sales, followed by LATAM at approximately 10.28M.
- USCA recorded the highest market profit margin at approximately 11.14%.
- Pacific Asia had the lowest market profit margin at approximately 10.37%.

**Business Recommendation:** Strengthen strategies for the Consumer segment and high-performing markets. Investigate the factors affecting profitability in Pacific Asia.

## Power BI Dashboard

The project dashboard is organized into four analytical pages:

1. **Executive Overview** – Overall sales, profit, profit margin, orders, and business performance.
2. **Delivery Performance** – Late shipments, shipping modes, delivery delays, and regional performance.
3. **Product & Profitability** – Product sales, category profitability, and profit margins.
4. **Customer & Market Analysis** – Customer segments, geographical markets, and sales performance.

## Project Structure

```text
Supply-Chain-Logistics-Analysis/
│
├── SQL/
│   ├── 01_Data_Quality_Checks.sql
│   ├── 02_Delivery_Performance.sql
│   ├── 03_Product_Profitability.sql
│   ├── 04_Sales_Trend_Analysis.sql
│   ├── 05_Customer_Market_Analysis.sql
│   └── 06_Executive_KPIs.sql
│
├── PowerBI/
│   └── Supply_Chain_Dashboard.pbix
│
├── Screenshots/
│   └── Dashboard screenshots
│
└── README.md
```

## Conclusion

This analysis highlights important opportunities to improve supply chain performance and business profitability. Delivery delays, differences in product margins, and declining sales trends require further investigation. The SQL analysis and Power BI dashboard provide a structured view of operational and financial performance, helping businesses identify areas that need attention and make more informed decisions.

## Disclaimer

This project is developed for learning and portfolio purposes using the publicly available DataCo Smart Supply Chain dataset. Business recommendations are based on the available dataset and should be validated with additional operational information before implementation.

## Author

**Data Analyst Portfolio Project**

Tools: SQL Server | Power BI | DAX | Data Analytics      
