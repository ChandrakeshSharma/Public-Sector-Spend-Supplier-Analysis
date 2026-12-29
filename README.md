# Public-Sector-Spend-Supplier-Analysis
<div align="center">

# 🏛️ Public Sector Spend & Supplier Analysis
### End-to-End Government Procurement Analytics Pipeline (Python • PostgreSQL • Power BI)

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Seaborn](https://img.shields.io/badge/Seaborn-4C72B0?style=for-the-badge&logo=python&logoColor=white)

*Analyzing 30,000+ public procurement records representing **129B** in awarded government contracts to uncover capital allocation trends, supplier concentration, and mega-contract dynamics.*

[📊 View Dashboard](#-executive-power-bi-dashboard) • [🔍 Key Findings](#-key-business-insights) • [⚙️ Data Pipeline](#%EF%B8%8F-end-to-end-architecture) • [🧮 DAX & SQL](#-technical-implementation)

</div>

---

## 📌 Business Problem & Objective

Public-sector procurement involves billions in taxpayer capital distributed across thousands of tenders and contractors. Raw tender logs are typically unstructured, contain duplicate entries, missing supplier names, and lack standardized spending categories.

**Project Goal:** Build an automated analytics pipeline to clean, categorize, warehouse, and visualize government procurement data so stakeholders can answer four core questions:
1. **Scale:** What is the total capital deployed and average contract value?
2. **Allocation:** Which operational sectors receive the highest budget share?
3. **Concentration:** Which suppliers dominate high-value public contracts?
4. **Seasonality & Trends:** How has annual government spending evolved over time?

---

## 📈 Executive KPI Snapshot

| Metric | Value | Analytical Context |
| :--- | :---: | :--- |
| **Total Procurement Spend** | **129B** | Cumulative awarded value across all valid tenders |
| **Total Unique Contracts** | **24K** | Distinct tender count (`DISTINCTCOUNT` to prevent double-counting) |
| **Average Contract Value** | **5.40M** | Typical deal size across public-sector awards |
| **High-Value Contracts ($1M+)** | **6K** | Mega-contracts driving the majority of capital outflow |
| **Peak Spending Year** | **2018 (23.8B)** | Highest full-year award volume (partial 2021 excluded) |

---

## 📊 Executive Power BI Dashboard

> *Tip: Replace the image path below with your exported high-resolution PNG or a 30-second GIF demo of your interactive slicers.*

![Public Sector Spend & Supplier Analysis Dashboard](assets/powerbi_dashboard.png)

*(Optional: [🔗 View Interactive Dashboard on novyPro](YOUR_NOVYPRO_LINK_HERE))*

---

## ⚙️ End-to-End Architecture

1. **Data Extraction & Cleaning (`Python / Pandas`)**
   - Ingested raw Excel procurement records (`government-procurement-via-gebiz.csv.xlsx`).
   - Removed duplicate entries, imputed missing supplier names (`Unknown`) and null award amounts (`0`), and stripped formatting characters (`"`, `'`, newlines, stray commas) to ensure database compatibility.
   - Engineered a rule-based **`Category`** feature classifying tenders into *IT & Software*, *Facilities & Construction*, *Professional Services*, *Event Management*, and *General / Other*.
2. **Relational Warehousing & Querying (`PostgreSQL / pgAdmin 4`)**
   - Loaded the cleaned dataset (`Bulletproof_Procurement_Data.csv`) into the `ProcureProject` database (`government_tenders` table).
   - Executed aggregation queries to rank top suppliers, isolate high-value tenders, and validate category totals.
3. **Exploratory Visual Analysis (`Matplotlib / Seaborn`)**
   - Generated publication-grade static visuals in Google Colab to validate distributions and outliers prior to BI modeling.
4. **Executive Reporting (`Power BI Desktop / DAX`)**
   - Built an F-pattern executive layout with dynamic Category slicers, custom DAX measures, and visual-level filtering to exclude incomplete 2021 data.

---

## 📉 Python EDA Visualizations

| Spend by Category | Annual Spending Trend (Excl. 2021) |
| :---: | :---: |
| ![Spend by Category](assets/1_spend_by_category.png) | ![Annual Trend](assets/2_annual_spending_trend.png) |

| Top 10 Government Agencies | Top 10 Suppliers (Excl. Unknown) |
| :---: | :---: |
| ![Top Agencies](assets/3_top_10_agencies.png) | ![Top Suppliers](assets/4_top_10_suppliers.png) |

---

## 🔍 Key Business Insights

* **Heavy Concentration in Infrastructure & Mega-Deals:** Two major construction firms—**Penta-Ocean Construction Co Ltd** (`4,104.42M`, **3.18%** market share across just 7 contracts) and **Samsung C&T Corporation** (`3,855.34M`, **2.99%** share across 6 contracts)—together capture **6.16%** of total spend from only 13 awards.
* **Core Operational Spend Drivers:** Outside of uncategorized/general tenders (`95,156M`), the largest structured budgets flow to **Facilities & Construction** (`12,859M`), **Professional Services** (`12,284M`), and **IT & Software** (`8,141M`), while **Event Management** accounts for `712M`.
* **Post-2018 Spending Contraction:** Full-year procurement grew steadily from `19.6B` (2015) to a peak of `23.8B` (2018), before tapering to `20.4B` (2019) and `16.3B` (2020)—reflecting macroeconomic tightening and pandemic-era project delays.
* **Data Hygiene Impact:** Filtering out partial 2021 records prevented a misleading visual cliff in executive trend reporting, ensuring year-over-year comparisons remain apples-to-apples.

---

## 🧮 Technical Implementation

<details>
<summary><b>Click to expand: Core DAX Measures (Power BI)</b></summary>

```dax
Total Spend = SUM('Bulletproof_Procurement_Data'[awarded_amt])

Total Contracts = DISTINCTCOUNT('Bulletproof_Procurement_Data'[Tender_no.])

Average Contract Value = DIVIDE([Total Spend], [Total Contracts])

High Value Contracts = 
CALCULATE(
    [Total Contracts], 
    'Bulletproof_Procurement_Data'[awarded_amt] >= 1000000
)

Market Share % = 
DIVIDE([Total Spend], 
    CALCULATE([Total Spend], ALL('Bulletproof_Procurement_Data'))
)


    [Total Spend], 
    CALCULATE([Total Spend], ALL('Bulletproof_Procurement_Data'))
)
