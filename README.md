# Regional Retail Sales & Delivery Performance Analysis (SQL + Excel MIS)

![MIS Executive Summary](mis_dashboard.png)

## Project Overview
An end-to-end business analysis and MIS reporting project evaluating regional sales performance, order value segmentation, and delivery SLA compliance across 4 regions (East, West, North, South).

## Tools & Skills Used
- **MySQL:** Relational joins (`INNER JOIN`), aggregations (`SUM`, `COUNT`, `AVG`), filtering (`WHERE`), and rule-based segmentation (`CASE WHEN`).
- **Microsoft Excel:** Dynamic KPI cards (`SUMIFS`, `COUNTIFS`), multi-level Pivot Tables, Interactive Slicers, and Conditional Formatting.

## Key Business Insights
- **Revenue Performance:** Generated **₹2,37,900** across **12 delivered orders** with an Average Order Value (AOV) of **₹19,825**.
- **Top Segments:** Corporate clients drove the majority of revenue in the West (₹71,000), South (₹53,500), and East (₹40,500) regions.
- **Delivery SLA Bottleneck:** Overall on-time delivery stood at **58.33%** (7 of 12 orders). Four out of five delayed deliveries occurred in East region non-metro cities (Durgapur, Bishnupur, Asansol), highlighting a need for regional courier optimization.

## Files Included
- `retail_sales_queries.sql` — Database schema, sample data, and KPI analysis queries.
- `retail_sales_master.xlsx` — Master dataset (`raw_data`) and executive dashboard (`MIS_summary`).
