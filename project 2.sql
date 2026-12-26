CREATE TABLE upi_raw (
    month_text  TEXT,
    banks_text  TEXT,
    volume_text TEXT,
    value_text  TEXT
);

SELECT * FROM upi_raw LIMIT 5;

SELECT COUNT(*) FROM upi_raw;

CREATE TABLE upi_monthly AS
SELECT TO_DATE(month_text, 'DD-MM-YYYY') AS month,
       banks_text::INT      AS banks_live,
       volume_text::NUMERIC AS volume_mn,
       value_text::NUMERIC  AS value_cr
FROM upi_raw;

SELECT COUNT(*) AS months,
MIN(month) AS first_month, 
MAX(month) AS last_month
FROM upi_monthly;

SELECT month, volume_mn, value_cr,
       ROUND(value_cr * 10 / NULLIF(volume_mn, 0), 0) AS avg_payment_rs
FROM upi_monthly
WHERE month IN ('2017-04-01', '2020-04-01', '2024-04-01', '2026-10-01')
ORDER BY month;

WITH fy AS (
  SELECT (CASE WHEN EXTRACT(MONTH FROM month) >= 4
               THEN EXTRACT(YEAR FROM month)
               ELSE EXTRACT(YEAR FROM month) - 1 END)::INT AS fy_start,
         COUNT(*) AS months,
         SUM(volume_mn) AS vol, SUM(value_cr) AS val
  FROM upi_monthly GROUP BY 1)
SELECT fy_start || '-' || RIGHT((fy_start + 1)::TEXT, 2) AS financial_year,
       months,
       ROUND(vol / 1000, 1)   AS volume_billion,
       ROUND(val / 100000, 1) AS value_lakh_cr,
       ROUND(100.0 * (vol - LAG(vol) OVER (ORDER BY fy_start))
             / NULLIF(LAG(vol) OVER (ORDER BY fy_start), 0), 1) AS volume_growth_pct
FROM fy ORDER BY fy_start;

-- (yearly growth): UPI volume grew from 0.9 billion in FY 2017-18 to 241.6 billion in FY 2025-26. 
-- Growth is still strong but slowing every year: 106% (2021-22), 82%, 57%, 42%, and 30% in 2025-26. 
-- That is typical of a maturing market.


WITH g AS (
  SELECT month, volume_mn, value_cr,
         LAG(volume_mn, 12) OVER (ORDER BY month) AS vol_prev,
         LAG(value_cr, 12)  OVER (ORDER BY month) AS val_prev
  FROM upi_monthly)
SELECT month,
       ROUND(100.0 * (volume_mn - vol_prev) / NULLIF(vol_prev, 0), 1) AS volume_yoy_pct,
       ROUND(100.0 * (value_cr - val_prev) / NULLIF(val_prev, 0), 1)  AS value_yoy_pct
FROM g
WHERE month >= '2025-12-01'
ORDER BY month;

-- (volume vs value): Value grows more slowly than volume. 
-- In FY 2025-26, volume grew 30.0% while value grew about 20.6% (314.2 vs 260.6 lakh crore). 
-- This matches Finding 1: the average payment is shrinking.


WITH g AS (
  SELECT month,
         100.0 * (volume_mn - LAG(volume_mn) OVER (ORDER BY month))
         / NULLIF(LAG(volume_mn) OVER (ORDER BY month), 0) AS mom_pct
  FROM upi_monthly)
SELECT TO_CHAR(month, 'MM-Mon') AS calendar_month,
       ROUND(AVG(mom_pct), 1)   AS avg_growth_vs_previous_month
FROM g
WHERE month >= '2022-01-01'
GROUP BY 1 ORDER BY 1;

-- (recent trend): Year-over-year volume growth slowed from 29.3% (Dec 2025) to 20.8% (Nov 2026). 
-- Value growth stayed steadier at about 16-22%.



SELECT month, banks_live, volume_mn, value_cr,
  ROUND(value_cr*10/NULLIF(volume_mn,0),0) AS avg_payment_rs,
  ROUND(100.0*(volume_mn-LAG(volume_mn,12) OVER (ORDER BY month))
        /NULLIF(LAG(volume_mn,12) OVER (ORDER BY month),0),1) AS volume_yoy_pct,
  ROUND(100.0*(value_cr-LAG(value_cr,12) OVER (ORDER BY month))
        /NULLIF(LAG(value_cr,12) OVER (ORDER BY month),0),1) AS value_yoy_pct
FROM upi_monthly WHERE month >= '2017-04-01' ORDER BY month;







