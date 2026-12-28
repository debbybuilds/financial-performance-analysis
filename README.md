# Tech & SaaS Financial Performance Analysis (Q2/Q3 2026)

An end-to-end financial analytics project extracting, transforming, and visualizing real SEC EDGAR filing data (`10-K` / `10-Q`) across 13 major Tech & SaaS companies to evaluate revenue scale, profitability, and Year-over-Year (YoY) growth.

![Tech & SaaS Financial Performance Dashboard](images/dashboard_preview.png)

## Executive Summary & Key Findings
* **Cohort Scale:** The 13-company Tech & SaaS cohort generated **$470.60B** in combined quarterly revenue, with an average operating margin of **29.56%** and average YoY revenue growth of **35.51%**.
* **Sub-Sector Leaders:**
  * **Digital Platforms** led total revenue at **$196.77B** (29.83% avg operating margin).
  * **Semiconductors** led growth at **60.46% avg YoY growth** ($123.89B total revenue, 31.54% avg operating margin).
  * **Hardware** posted the highest segment operating margin at **32.62%** ($109.42B revenue).
  * **Enterprise SaaS** averaged **36.36% YoY growth** at a **27.55%** operating margin ($40.52B revenue).
* **Outlier Performers:** **NVIDIA** ranked #1 in operating margin (**66.24%**) while posting **105.85%** YoY revenue growth ($96.22B), followed closely in the high-growth/high-margin quadrant by **Palantir** (47.12% operating margin, 92.83% YoY growth).

## Tech Stack & Methodology
* **SQL (PostgreSQL & DBeaver):** Joined SEC `raw_sub` and `raw_num` tables, pivoted P&L line items using conditional aggregation (`CASE WHEN`), and applied CTEs and Window Functions (`LAG` for YoY growth, `RANK` for margin ranking) while filtering for single-quarter (`qtrs = 1`) USD figures.
* **Spreadsheet Modeling (Google Sheets / Excel):** Built a 3-tab architecture (`01_raw_data`, `02_analysis`, `03_dashboard`) featuring deterministic sub-sector mapping, PivotTables, an interactive `XLOOKUP` company lookup card, and executive visualizations.
* **Version Control (Git & GitHub):** Managed reproducible SQL scripts, processed outputs, and workbook deliverables.

## Repository Structure
```text
├── sql/
│   └── 02_tech_saas_financials.sql      # Multi-company P&L, YoY growth, & margin ranking query
├── data/
│   └── processed/
│       └── tech_saas_financials.csv     # Clean 26-row analytical dataset (2025 vs. 2026)
├── excel/
│   └── tech_saas_financial_dashboard.xlsx # 3-tab financial model & executive dashboard
└── images/
    └── dashboard_preview.png            # Executive dashboard preview

```
