# Olist E-Commerce Operations & Logistics Analytics (Excel + MySQL)

An end-to-end **Microsoft Excel (Power Query, Power Pivot, DAX)** and **MySQL** analytics project auditing fulfillment SLAs, delivery-to-review impact, freight ratios, and payment integrity across the **Olist Brazilian E-Commerce** dataset.

## Executive Excel Dashboard (2018 Operational Slice)

## MySQL KPI & Window Function Output

## Key Business Findings

* **2018 Revenue & Volume (Excel Power Pivot):** Analyzed **54,011 orders** and **61,416 line items** generating **R\$ 8,643,697** in revenue.
* **Delivery SLA & Customer Satisfaction:** Maintained a **92.3% on-time delivery rate** (**7.7%** late) and **4.09 / 5.00** average review score, with SQL SLA segmentation confirming late deliveries sharply depress review ratings.
* **Freight & Payment Integrity:** Measured a **16.7% average freight-to-price ratio** across product categories and flagged **R\$ 56,065.45** in canceled-order payment variance during reconciliation.
* **SQL Query Performance Optimization:** Added **9 strategic indexes** across order, customer, item, payment, and product join keys, cutting a 5-table window-function ranking query (`Top 3 Categories per State`) from a **30-second timeout to 1.67 seconds** (**94% faster**).

## Technical Architecture

### Part A — Microsoft Excel (Power Query & Power Pivot)

* Loaded and cleaned 7 Olist CSVs in **Power Query** (merging English product category translations and filtering the 2018 operational slice).
* Modeled a **Star Schema** in **Power Pivot** with a dedicated `Calendar` table, 4 SLA/fulfillment calculated columns, and **12+ explicit DAX measures**.
* Built an interactive Executive Dashboard backed by isolated PivotTables and Slicers for zero-break KPI card linking.

### Part B — MySQL & Python ETL

* **`sql/load_csvs_to_mysql.py`:** Automated Python (`pandas` + `SQLAlchemy` + `pymysql`) loader ingesting all 7 full Olist tables into `olist_db` using environment-variable credentials (`$env:MYSQL_PASSWORD`).
* **`sql/01_schema_and_indexes.sql`:** Created 9 join-key and timestamp indexes across fact and dimension tables.
* **`sql/02_data_quality_audit.sql`:** Audited duplicate keys, null timestamps, orphan records, and payment-vs-item mismatches.
* **`sql/03_business_kpis_ctes_windows.sql`:** Executed 5 multi-CTE and window-function queries (Monthly Revenue & MoM Growth `0.83s`, Category Pareto `0.50s`, Top 3 Categories per State `1.67s`, SLA Review Impact `1.05s`, Freight Ratio by Category `0.53s`).
* **`sql/04_reporting_views.sql`:** Created a unified denormalized analytical view (`vw_olist_operations`) for downstream reporting.

## Repository Structure

```text
Olist-Operations-Analytics/
├── excel/
│   └── Olist_Operations_Analytics.xlsx    # Excel Power Query + Power Pivot workbook
├── sql/
│   ├── load_csvs_to_mysql.py              # Python -> MySQL automated ETL loader
│   ├── 01_schema_and_indexes.sql          # Performance indexes on join keys
│   ├── 02_data_quality_audit.sql          # Integrity & null/duplicate checks
│   ├── 03_business_kpis_ctes_windows.sql  # 5 CTE & Window Function KPI queries
│   └── 04_reporting_views.sql             # Unified vw_olist_operations view
├── assets/
│   ├── excel_dashboard.png                # Excel Executive Dashboard screenshot
│   └── mysql_kpis.png                     # MySQL query execution screenshot
└── README.md
```

## Dataset

Source: [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) *(raw CSVs excluded via `.gitignore`)*.