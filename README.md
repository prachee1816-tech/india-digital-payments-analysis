# India Digital Payments Analysis

Two data projects on digital payments in India, using Excel, SQL, Python and Power BI.

## Project 1: Who uses digital payments in India?

**Question:** What separates adults who use digital payments from those who don't?
**Data:** World Bank Global Findex 2025, India (3,000 adults). Download it from the World Bank Microdata Library (not included here, per its terms of use).
**Tools:** Excel (checks), Python (cleaning), SQL/SQLite (analysis), Power BI (dashboard)

### Method
1. Kept 23 of 199 columns; checked missing values and duplicates (3 blanks, 0 duplicates).
2. Labelled coded columns (for example 1 = Female).
3. Used survey weights so results represent India's adults. Unweighted: 51.3%. Weighted: 48.5%.
4. Checked the dashboard values against the SQL results.

### Key findings
- Men 54.1% vs women 42.7% use digital payments (gap of 11 points).
- The gender gap is 19 points in urban areas and 8 points in rural areas.
- Education: 40.7% (primary or less) to 74.5% (tertiary or more).
- Internet users 64.1% vs non-users 35.3%.
- Rural (48.2%) and urban (49.0%) are almost equal.
- Paying a utility bill from an account: men 15.5%, women 8.5%.

### Limitations
This survey shows patterns, not causes. The 65+ group has only 164 people.

### Files
- `PROJECT_1.ipynb`: full analysis (Python and SQL, with findings)
- `findex_dashboard.pbix`: Power BI file

![Project 1 dashboard](findex_dashboard.png)

## Project 2: UPI growth in India (2017 to 2026)

**Question:** How fast has UPI grown, and how is its use changing?
**Data:** NPCI UPI monthly statistics, April 2016 to November 2026 (128 months).
**Tools:** Excel/Power Query (cleaning), PostgreSQL (analysis), Power BI (dashboard)

### Method
1. Combined yearly NPCI files and removed duplicate months.
2. Loaded the data into PostgreSQL and used SQL (including LAG) for year-over-year growth, yearly totals and seasonality.
3. Checked results against official figures (FY 2025-26: 241.6 billion payments).

### Key findings
- Volume grew from 0.9 billion (FY 2017-18) to 241.6 billion (FY 2025-26).
- Growth is slowing: 106% (2021-22) down to 30% (2025-26).
- The average payment fell from ₹3,155 (Apr 2017) to ₹1,238 (Oct 2026).
- Volume grows faster than value, so UPI is used for smaller payments.
- Banks live on UPI grew from 48 to 763.

### Limitations
FY 2026-27 covers 8 months only and is excluded from the yearly chart. Seasonality uses 2022 to 2026.

### Files
- `project 2.sql`: all SQL queries
- `excel_UPI_monthly.csv`: cleaned NPCI data
- `fy_growth.csv`, `seasonality.csv`, `upi_dashboard.csv`: query results used in the dashboard
- `p2.pbix`: Power BI file

![Project 2 dashboard](dashboard.png)
