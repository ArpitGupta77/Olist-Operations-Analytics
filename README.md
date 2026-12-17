# Olist E-Commerce Operations & SLA Analytics (Excel -> MySQL -> Power BI)

End-to-end revenue, payment reconciliation, and delivery SLA analysis on the [Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (2018 operational slice in Excel: 54,011 orders, 61,416 line items; full 100k+ dataset scaled to MySQL & Power BI).

[assets/excel_dashboard.png]

## 2018 Executive KPIs (Excel Power Pivot)
- **Total Revenue:** R$ 8,643,697
- **On-Time Delivery Rate:** 92.3% (7.7% late deliveries)
- **Average Review Score:** 4.09 / 5.00
- **Average Freight-to-Price Ratio:** 16.7%
- **Canceled-Order Payment Variance:** R$ 56,065.45

## Tech Stack
- **Excel (excel/):** Power Query ETL, 7-table Star Schema, 12+ explicit DAX measures (DATEADD, DIVIDE, CALCULATE, LOOKUPVALUE), PivotTables, Slicers, and Executive Dashboard
- **MySQL (sql/):** Normalized schema + indexes, Data Quality Audit, CTEs & Window Functions, Reporting Views
- **Power BI (powerbi/):** Interactive 3-page report with DAX & Row-Level Security *(next phase)*

## Folder Structure
- excel/ — Workbook & exported executive PDF
- sql/ — MySQL scripts
- powerbi/ — Power BI report
- ssets/ — Dashboard screenshots
- data_raw/ — Excluded via .gitignore (download from Kaggle link above)
