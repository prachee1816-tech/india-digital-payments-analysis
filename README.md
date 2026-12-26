# India Digital Payments Analysis

Two data projects on digital payments in India, using Excel, SQL, Python and Power BI.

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

![UPI dashboard](dashboard.png)

## Project 1: Who uses digital payments in India? (in progress)
Uses the World Bank Global Findex 2025 survey for India (3,000 adults).
