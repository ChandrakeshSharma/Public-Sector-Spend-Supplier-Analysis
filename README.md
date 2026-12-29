<div align="center">

# Public Sector Spend & Supplier Analysis

![Python](https://img.shields.io/badge/Python-Data%20Cleaning%20%26%20EDA-3776AB?style=flat&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL%20Analysis-336791?style=flat&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=flat&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-Measures-7B2CBF?style=flat)
![Status](https://img.shields.io/badge/Status-Completed-2EA043?style=flat)

**An end-to-end Python, PostgreSQL, and Power BI portfolio project analyzing government procurement spend, supplier concentration, category allocation, and multi-year contracting trends.**

*The project transforms 30,000+ raw public tender records representing **129B** in awarded contracts into structured insights covering full-year spending from 2015 to 2020.*

</div>

---

## 📑 Table of Contents

- [About This Project](#about-this-project)
- [Problem Statement](#problem-statement)
- [Business Questions](#business-questions)
- [Dataset Overview](#dataset-overview)
- [Project Structure](#project-structure)
- [Methodology](#methodology)
  - [1. Python Data Preparation & EDA](#1-python-data-preparation--eda)
  - [2. PostgreSQL Warehousing & Analysis](#2-postgresql-warehousing--analysis)
  - [3. KPI & DAX Calculation](#3-kpi--dax-calculation)
- [Dashboard & EDA Screenshots](#dashboard--eda-screenshots)
- [Key Findings](#key-findings)
- [Overall KPI Summary](#overall-kpi-summary)
- [Business Recommendations](#business-recommendations)
- [Technical Specifications](#technical-specifications)
- [How to Review the Project](#how-to-review-the-project)

---

## About This Project

This project analyzes public-sector procurement activity using Python for data cleaning and exploratory visualization, PostgreSQL for relational storage and analytical querying, and Power BI for executive reporting.

The analysis focuses on total capital deployed, spending distribution across operational categories, supplier market-share concentration, and year-over-year spending trends.

The project demonstrates:
- **Python data engineering:** Cleaning raw tender logs, removing duplicates, handling missing values, and engineering rule-based spending categories.
- **SQL business analysis:** Storing structured records in PostgreSQL and running aggregation queries to rank suppliers, agencies, and high-value contracts.
- **KPI & DAX calculation:** Building dynamic measures for Total Spend, Unique Contracts, Average Contract Value, High-Value Contracts ($1M+), and Market Share %.
- **Power BI reporting:** Presenting executive metrics and interactive category filtering in an F-pattern dashboard layout.
- **Business interpretation:** Translating procurement patterns into practical recommendations while accounting for incomplete reporting periods.

---

## Problem Statement

Public-sector procurement distributes billions in capital across thousands of tenders, agencies, and vendors. Raw tender records often contain duplicate entries, unstandardized text, missing supplier names, and partial-year data that distort executive reporting. Examining spend, contract volume, supplier concentration, and annual trends together provides a clear view of where government capital flows and where vendor dependency is highest.

---

## Business Questions

1. **Overall Scale:** What is the total procurement spend, unique contract count, and average contract value across the dataset?
2. **Category Allocation:** Which operational categories absorb the largest share of government procurement budgets?
3. **Supplier Concentration:** Which suppliers dominate public contracts, and what percentage of total market share do they capture?
4. **High-Value Deal Dynamics:** How many mega-contracts ($1M+) are awarded, and how heavily do they influence total spend?
5. **Annual Spending Trends:** How has government procurement spending evolved over complete calendar years, and what happens when partial-year data is excluded?

---

## Dataset Overview

The project uses one raw procurement dataset and produces one cleaned, analytics-ready dataset.

| Dataset | Description |
| :--- | :--- |
| `government-procurement-via-gebiz.csv.xlsx` | Raw public tender records containing tender numbers, agencies, award dates, supplier names, and awarded amounts. |
| `Bulletproof_Procurement_Data.csv` | Cleaned dataset with duplicates removed, nulls handled, text sanitized for SQL import, and an engineered `Category` column. |

---

## Project Structure

```text
Public-Sector-Spend-Analysis/
│
├── Dataset/
│   ├── government-procurement-via-gebiz.csv.xlsx
│   └── Bulletproof_Procurement_Data.csv
│
├── Python/
│   └── procurement_cleaning_and_eda.ipynb
│
├── SQL/
│   └── procurement_analysis.sql
│
├── Power BI/
│   ├── Public_Sector_Spend_Analysis.pbix
│   └── Public_Sector_Spend_Analysis.pdf
│
├── Screenshots/
│   ├── PowerBI_Executive_Dashboard.png
│   ├── 1_spend_by_category.png
│   ├── 2_annual_spending_trend.png
│   ├── 3_top_10_agencies.png
│   └── 4_top_10_suppliers.png
│
└── README.md

Methodology1. Python Data Preparation & EDAThe Python script (procurement_cleaning_and_eda.ipynb) ingests the raw Excel file and prepares a clean, database-ready CSV.The preparation process:Removes duplicate tender records and standardizes date and numeric formats.Imputes missing supplier names as Unknown and missing award amounts as 0.Strips special characters (", ', newlines, stray commas) to prevent PostgreSQL import errors.Classifies tenders into five business categories: Facilities & Construction, Professional Services, IT & Software, Event Management, and General / Other.Generates exploratory Matplotlib and Seaborn charts to validate distributions before dashboarding.Output: Bulletproof_Procurement_Data.csv2. PostgreSQL Warehousing & AnalysisThe cleaned CSV is loaded into a PostgreSQL database (ProcureProject) via pgAdmin 4. Analytical SQL queries answer the core business questions:Query FocusPurposeCategory Spend AggregationRanks operational categories by total awarded value and contract countTop Supplier ConcentrationIdentifies highest-earning vendors excluding Unknown recordsHigh-Value Tender FilteringIsolates mega-contracts valued at $1M or moreAnnual Spend TrendSummarizes year-over-year spending across complete calendar years3. KPI & DAX CalculationCore business metrics are calculated in Power BI using explicit DAX measures rather than implicit column sums:Code snippetTotal Spend = SUM('Bulletproof_Procurement_Data'[awarded_amt])

Total Contracts = DISTINCTCOUNT('Bulletproof_Procurement_Data'[Tender_no.])

Average Contract Value = DIVIDE([Total Spend], [Total Contracts])

High Value Contracts = CALCULATE([Total Contracts], 'Bulletproof_Procurement_Data'[awarded_amt] >= 1000000)

Market Share % = DIVIDE([Total Spend], CALCULATE([Total Spend], ALL('Bulletproof_Procurement_Data')))
Dashboard & EDA ScreenshotsExecutive Power BI DashboardPython Exploratory Visuals (Matplotlib & Seaborn)Spend by CategoryAnnual Spending Trend (Excl. 2021)Top 10 Government AgenciesTop 10 SuppliersKey Findings1. Supplier ConcentrationPenta-Ocean Construction Co Ltd was the largest single supplier, capturing 4,104.42M (3.18% market share) across just 7 contracts.Samsung C&T Corporation ranked second with 3,855.34M (2.99% market share) across 6 contracts.Together, these two infrastructure contractors accounted for 7,959.77M (6.16% of total government spend) from only 13 contracts.Interpretation: A small number of high-value infrastructure awards drive a disproportionate share of total public expenditure, creating high vendor concentration in large-scale construction.2. Category AllocationOutside of uncategorized/general tenders (95,156M), Facilities & Construction led structured spend at 12,859M, followed closely by Professional Services (12,284M) and IT & Software (8,141M).Event Management represented the smallest structured category at 712M.Interpretation: Core physical infrastructure, consulting, and digital transformation account for the vast majority of identifiable public-sector budgets, while the large General / Other bucket highlights an opportunity for stricter tender-tagging standards at the source.3. Annual Spending TrendsFull-year procurement spend rose steadily from 19.6B (2015) and 21.0B (2016) to 22.9B (2017), peaking at 23.8B in 2018.Spending subsequently contracted to 20.4B in 2019 and 16.3B in 2020.Interpretation: Excluding incomplete 2021 records eliminated a misleading visual cliff and revealed a clear post-2018 contraction aligned with fiscal tightening and 2020 pandemic-related project delays.Overall KPI SummaryMetricResultTotal Procurement Spend129BTotal Unique Contracts24KAverage Contract Value5.40MHigh-Value Contracts ($1M+)6KPeak Full-Year Spend23.8B (2018)Analysis Period (Trend)2015 – 2020 (Partial 2021 Excluded)Business RecommendationsEnforce Standardized Tender Tagging: Reduce the 95,156M General / Other bucket by requiring mandatory category codes at tender submission, improving budget visibility for leadership.Monitor Mega-Contract Vendor Dependency: Track supplier concentration across the 6K high-value contracts ($1M+) to maintain competitive bidding and mitigate single-vendor delivery risk.Audit Post-2018 Spend Contraction: Review the 2019–2020 decline (23.8B to 16.3B) by agency to distinguish intentional cost savings from delayed infrastructure backlogs.Exclude Partial Periods in YoY Reporting: Standardize executive trend views to compare complete fiscal years or year-to-date (YTD) cohorts so partial-year data does not distort strategic decisions.These recommendations reflect patterns observed in the available public procurement dataset and are not a substitute for internal audit or contract-level compliance reviews.Technical SpecificationsComponentTechnology / ApproachData InputRaw Excel (.xlsx)Data Cleaning & EDAPython (pandas, matplotlib, seaborn) in Google ColabDatabase & QueryingPostgreSQL (pgAdmin 4)DashboardMicrosoft Power BI DesktopMeasuresCustom DAX (SUM, DISTINCTCOUNT, DIVIDE, CALCULATE, ALL)Output FormatsCSV, IPYNB, SQL, PBIX, PDF, PNG, MarkdownAnalysis TypeDescriptive and exploratory public-sector spend analysisHow to Review the ProjectReview the Source Data: Inspect the raw and cleaned files inside the Dataset/ folder.Inspect the Pipeline: Open Python/procurement_cleaning_and_eda.ipynb to view the cleaning logic and EDA plots, and SQL/procurement_analysis.sql for the PostgreSQL queries.Explore the Dashboard: View the static report in Power BI/Public_Sector_Spend_Analysis.pdf, or open the .pbix file in Power BI Desktop to interact with the Category slicer and DAX measures.
Key Findings1. Supplier ConcentrationPenta-Ocean Construction Co Ltd was the largest single supplier, capturing 4,104.42M (3.18% market share) across just 7 contracts.Samsung C&T Corporation ranked second with 3,855.34M (2.99% market share) across 6 contracts.Together, these two infrastructure contractors accounted for 7,959.77M (6.16% of total government spend) from only 13 contracts.Interpretation: A small number of high-value infrastructure awards drive a disproportionate share of total public expenditure, creating high vendor concentration in large-scale construction.2. Category AllocationOutside of uncategorized/general tenders (95,156M), Facilities & Construction led structured spend at 12,859M, followed closely by Professional Services (12,284M) and IT & Software (8,141M).Event Management represented the smallest structured category at 712M.Interpretation: Core physical infrastructure, consulting, and digital transformation account for the vast majority of identifiable public-sector budgets, while the large General / Other bucket highlights an opportunity for stricter tender-tagging standards at the source.3. Annual Spending TrendsFull-year procurement spend rose steadily from 19.6B (2015) and 21.0B (2016) to 22.9B (2017), peaking at 23.8B in 2018.Spending subsequently contracted to 20.4B in 2019 and 16.3B in 2020.Interpretation: Excluding incomplete 2021 records eliminated a misleading visual cliff and revealed a clear post-2018 contraction aligned with fiscal tightening and 2020 pandemic-related project delays.Overall KPI SummaryMetricResultTotal Procurement Spend129BTotal Unique Contracts24KAverage Contract Value5.40MHigh-Value Contracts ($1M+)6KPeak Full-Year Spend23.8B (2018)Analysis Period (Trend)2015 – 2020 (Partial 2021 Excluded)Business RecommendationsEnforce Standardized Tender Tagging: Reduce the 95,156M General / Other bucket by requiring mandatory category codes at tender submission, improving budget visibility for leadership.Monitor Mega-Contract Vendor Dependency: Track supplier concentration across the 6K high-value contracts ($1M+) to maintain competitive bidding and mitigate single-vendor delivery risk.Audit Post-2018 Spend Contraction: Review the 2019–2020 decline (23.8B to 16.3B) by agency to distinguish intentional cost savings from delayed infrastructure backlogs.Exclude Partial Periods in YoY Reporting: Standardize executive trend views to compare complete fiscal years or year-to-date (YTD) cohorts so partial-year data does not distort strategic decisions.These recommendations reflect patterns observed in the available public procurement dataset and are not a substitute for internal audit or contract-level compliance reviews.Technical SpecificationsComponentTechnology / ApproachData InputRaw Excel (.xlsx)Data Cleaning & EDAPython (pandas, matplotlib, seaborn) in Google ColabDatabase & QueryingPostgreSQL (pgAdmin 4)DashboardMicrosoft Power BI DesktopMeasuresCustom DAX (SUM, DISTINCTCOUNT, DIVIDE, CALCULATE, ALL)Output FormatsCSV, IPYNB, SQL, PBIX, PDF, PNG, MarkdownAnalysis TypeDescriptive and exploratory public-sector spend analysisHow to Review the ProjectReview the Source Data: Inspect the raw and cleaned files inside the Dataset/ folder.Inspect the Pipeline: Open Python/procurement_cleaning_and_eda.ipynb to view the cleaning logic and EDA plots, and SQL/procurement_analysis.sql for the PostgreSQL queries.Explore the Dashboard: View the static report in Power BI/Public_Sector_Spend_Analysis.pdf, or open the .pbix file in Power BI Desktop to interact with the Category slicer and DAX measures.
