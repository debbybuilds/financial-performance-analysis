# Tech & SaaS Financial Performance Analysis (Q2/Q3 2026)

An end-to-end financial analytics project extracting, transforming, statistically testing, and visualizing real SEC EDGAR filing data (`10-K` / `10-Q`) across 13 major Tech & SaaS companies to evaluate revenue scale, profitability, YoY growth, and Rule of 40 performance.

## Live Interactive Dashboard
**[Explore the Interactive Tableau Public Dashboard](https://public.tableau.com/app/profile/deborah.ologundudu2984/viz/TechSaaSFinancialPerformanceDashboardQ2Q32026/TechSaaSFinancialDashboard)**

![Tech & SaaS Financial Performance Dashboard](images/dashboard_preview.png)

## Executive Summary & Key Findings
* **Cohort Scale:** The 13-company Tech & SaaS cohort generated **$470.60B** in combined quarterly revenue, with an average operating margin of **29.56%** and average YoY revenue growth of **35.51%**.
* **Sub-Sector Leaders:**
  * **Digital Platforms** led total revenue at **$196.77B** (29.83% avg operating margin).
  * **Semiconductors** led growth at **60.46% avg YoY growth** ($123.89B total revenue, 31.54% avg operating margin).
  * **Hardware** posted the highest segment operating margin at **32.62%** ($109.42B revenue).
  * **Enterprise SaaS** averaged **36.36% YoY growth** at a **27.55%** operating margin ($40.52B revenue).
* **Rule of 40 Benchmark:** **9 of 13 companies** cleared the 40% Rule of 40 threshold, led by **NVIDIA (172.1)** and **Palantir (140.0)**, while **Airbnb (37.6)**, **Intel (36.6)**, **Datadog (36.1)**, and **Salesforce (31.4)** fell just below 40.
* **Statistical Outlier Effect (Pearson vs. Spearman):** Raw linear correlation suggested a significant positive link between Operating Margin and YoY Growth (**Pearson $r = 0.603, p = 0.0291$**), but rank correlation showed no significant relationship (**Spearman $\rho = 0.154, p = 0.6158$**). High-leverage outliers **NVIDIA** and **Palantir** heavily skew the linear trend.

## Python EDA Visuals
| Rule of 40 Ranking | Growth vs. Margin (Outlier Effect) |
| :---: | :---: |
| ![Rule of 40 Ranking](images/rule_of_40_ranking.png) | ![Margin vs Growth EDA](images/margin_vs_growth_eda.png) |

## Tech Stack & Methodology
* **SQL (PostgreSQL & DBeaver):** Joined SEC `raw_sub` and `raw_num` tables, pivoted P&L line items using conditional aggregation (`CASE WHEN`), and applied CTEs and Window Functions (`LAG` for YoY growth, `RANK` for margin ranking) while filtering for single-quarter (`qtrs = 1`) USD figures.
* **Spreadsheet Modeling (Google Sheets / Excel):** Built a 3-tab architecture (`01_raw_data`, `02_analysis`, `03_dashboard`) featuring deterministic sub-sector mapping, PivotTables, an interactive `XLOOKUP` company lookup card, and executive visualizations.
* **Python (Pandas, SciPy, Matplotlib, Seaborn):** Conducted data auditing, datetime conversion, Rule of 40 feature engineering, Pearson vs. Spearman correlation testing, and publication-grade visual EDA in Jupyter Notebook.
* **BI Dashboarding (Tableau Public):** Built calculated fields (`Report Year`, `Sub-Sector`, `Rule of 40 score`, `Rule of 40 Status`), executive KPI cards, a constant 40% benchmark line, and interactive cross-filtering across all views.
* **Version Control (Git & GitHub):** Managed reproducible SQL scripts, processed datasets, notebooks, and portfolio deliverables.

## Repository Structure
```text
├── sql/
│   └── 02_tech_saas_financials.sql        # Multi-company P&L, YoY growth, & margin ranking query
├── data/
│   └── processed/
│       └── tech_saas_financials.csv       # Clean 26-row analytical dataset (2025 vs. 2026)
├── excel/
│   └── tech_saas_financial_dashboard.xlsx # 3-tab financial model & executive dashboard
├── notebooks/
│   └── 01_financial_eda.ipynb             # Pandas EDA, Rule of 40, & statistical testing
└── images/
    ├── dashboard_preview.png              # Executive dashboard preview
    ├── rule_of_40_ranking.png             # Ranked Rule of 40 bar chart
    └── margin_vs_growth_eda.png           # Annotated Growth vs. Margin scatter plot

