# Tips Dataset — Analysis Report

## Overview

This report summarizes exploratory analysis performed on the `tips` dataset (Seaborn). The dataset contains 244 rows and 7 columns: `total_bill`, `tip`, `sex`, `smoker`, `day`, `time`, and `size`.

---

## 1. Data Composition

- Rows × Columns: 244 × 7
- Columns and types:
  - `total_bill` (numeric) — bill amount
  - `tip` (numeric) — tip amount
  - `sex` (categorical) — Male/Female
  - `smoker` (categorical) — Yes/No
  - `day` (categorical) — day of week
  - `time` (categorical) — Lunch/Dinner
  - `size` (numeric, integer) — party size
- Missing values: none detected

### Key composition observations
- Numeric fields appropriate for summary statistics; categorical fields for group comparisons.
- `size` concentrated at small integers (1–3). No data cleaning necessary for missing values.

---

## 2. Descriptive Statistics (Numeric)

- `total_bill`:
  - Mean ≈ 19.79
  - Median ≈ 17.80
  - Distribution: right-skewed, some high-value outliers.
- `tip`:
  - Mean ≈ 2.99
  - Median ≈ 2.90
  - Distribution: right-skewed; increases with `total_bill`.
- `size`:
  - Mostly 1–3; low variance in party size.

> Use median and IQR as robust measures due to skewness.

---

## 3. Data Distribution (Plots)

Recommended visualizations included in the notebook:
- Histograms with KDE for `total_bill`, `tip`, and `size`.
- Boxplots to highlight outliers for `total_bill` and `tip`.
- Count plots for categorical variables to show class balance.

Interpretation:
- `total_bill` and `tip` are right-skewed; boxplots show a few high-value outliers.
- `size` is discrete and concentrated at small values.

---

## 4. Data Comparison (Group Analysis)

Grouped aggregations and plots performed:
- Mean/median/std of `total_bill` and `tip` by `sex` and `day`.
- Boxplots of `total_bill` by `sex` and violin plots by `day`.

Findings:
- Weekend/late days often show higher median bills.
- Differences by `sex` are small in mean/median but visible in variability.

---

## 5. Data Relationships

- Correlation: `total_bill` and `tip` have a strong positive correlation.
- Scatter + regression: `tip` generally increases with `total_bill`, though variability exists.

Implication:
- `total_bill` is a strong predictor of `tip`. Consider including `size` and `time/day` when modeling tipping behavior.

---

## 6. Recommendations

- Report both mean and median (and IQR) when summarizing amounts.
- For parametric models, consider log-transforming `total_bill` and `tip` or using robust regressions.
- When modeling tips, include `total_bill`, `size`, `time`, and `day`; investigate interactions.

---

## 7. Files & Reproducibility

- Notebook: `scripts/01_data_analysis.ipynb` — contains code, plots, and short interpretations.
- This report: `reports/tips_analysis_report.md`.

---

## 8. How to convert this report to PDF

Prerequisite: `pandoc` and a LaTeX engine (e.g., TeX Live or MiKTeX) installed.

Command (PowerShell or CMD):

pandoc reports/tips_analysis_report.md -o reports/tips_analysis_report.pdf --pdf-engine=pdflatex

Or run the provided PowerShell helper: `scripts\convert_to_pdf.ps1` (Windows).

If you prefer Python-based conversion, install `pypandoc` or render the notebook to PDF via `nbconvert`.

---

## 9. Conclusion

The `tips` dataset is clean and ready for further analysis or modeling. The principal insight: larger bills are associated with larger tips; day/time and group size provide additional explanatory power.
