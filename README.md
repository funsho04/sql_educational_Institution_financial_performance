# Ambike International School — Financial Performance Analysis (SQL Server) · FY 2025

![Ambike International School Financial Performance 2025 dashboard](images/ambike-international-school-dashboard.svg)

**Ambike International School** was established in **2015** and has **1,000 students** in this dataset — **Primary School (420)**, **Junior Secondary (310)** and **Senior Secondary (270)**. This project uses **Microsoft SQL Server (SSMS 22)** and **T-SQL** to analyse the school's FY 2025 transactions, budgets and fee collection, and to turn the results into management reporting and decision-ready insights.

> **Data notice:** The dataset is synthetic and created for educational and portfolio demonstration purposes. It does not represent an actual institution or real financial records. Operating surplus is a management measure from the transaction data, not audited net profit.

## Key financial results

| Metric | Result |
|---|---:|
| Total revenue | ₦630,172,000 |
| Total expenses | ₦431,177,000 |
| Operating surplus | ₦198,995,000 |
| Surplus margin | 31.58% |
| Revenue budget attainment | 100.96% (₦630.172m vs ₦624.195m budget) |
| Approved expense budget | ₦428,805,000 |
| Budget variance (budget less actual) | −₦2,372,000 (0.55% overspend) |
| Fees invoiced | ₦673,854,000 |
| Fees collected | ₦589,324,000 |
| Outstanding fees | ₦84,530,000 |
| Fee collection rate | 87.46% |

## Management findings

- The school generated an operating surplus of **₦198.995 million (31.58% margin)** and recorded a positive surplus in **every month**.
- Revenue beat budget (**100.96%** attainment), but expenses exceeded the approved budget by **₦2.372 million**, with expenditure above budget in **eight months** and below in four — monthly cost monitoring needs tightening.
- **Staff Salaries** overspent by **₦2.19 million**, almost the entire annual overspend, making payroll the first place to look for cost control.
- **Primary School** was the largest revenue contributor (₦258.658m, 41.05% of revenue) with the highest departmental surplus (₦130.065m, 50.28% margin). Junior and Senior Secondary also recorded positive surpluses; Administration and ICT & E-Learning costs should be read in the context of shared institutional overheads.
- Fee collection was **87.46%**, leaving **₦84.530 million** outstanding — the clearest opportunity for stronger collection follow-up. Junior Secondary collected best (**89.36%**), ahead of Primary School (86.63%) and Senior Secondary (86.47%).
- Fee collection is reported separately from transaction revenue and is never added to it, to avoid double counting.

## How to run

1. Clone or download this repository.
2. Open **SSMS 22**, open [`00_Create_Database_and_Load_Data.sql`](Educational_Institution_Financial_Analysis_SQL_Project/SQL/00_Create_Database_and_Load_Data.sql), replace the `C:\Path\To\Repository` folder path with your local path, and run it. It creates the `Ambike_SQL_Project` database and tables and loads the three CSVs (660 / 660 / 36 rows).
3. Run scripts **01–09** in numerical order. They are read-only analytical queries and do not alter the source tables.
4. Compare your outputs with the key results above and the screenshots below.

## Scripts

| Script | What it does |
|---|---|
| [00_Create_Database_and_Load_Data.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/00_Create_Database_and_Load_Data.sql) | Creates the database/tables and loads the CSV datasets |
| [01_Data_Overview_and_Validation.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/01_Data_Overview_and_Validation.sql) | Row counts, duplicates, NULL/negative checks, date–month agreement, fee reconciliation |
| [02_Budget_Analysis.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/02_Budget_Analysis.sql) | Monthly and annual revenue/expense budgets and budgeted surplus |
| [03_Revenue_and_Expenditure_Analysis.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/03_Revenue_and_Expenditure_Analysis.sql) | Revenue/expenditure by department and category, with % share and `RANK()` |
| [04_Departmental_Financial_Performance.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/04_Departmental_Financial_Performance.sql) | Departmental surplus, margin, revenue share, expense ratio and per-student metrics |
| [05_Budget_vs_Actual_Analysis.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/05_Budget_vs_Actual_Analysis.sql) | Budget vs actual by month, department and category; revenue attainment; variance drivers |
| [06_Fee_Collection_Analysis.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/06_Fee_Collection_Analysis.sql) | Monthly and departmental fee collection rates and per-student fees |
| [07_Monthly_Financial_Performance.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/07_Monthly_Financial_Performance.sql) | Monthly surplus, margin, budget variance, collection rate, cumulative surplus and month-on-month change (`LAG()`) |
| [08_Executive_Financial_Summary.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/08_Executive_Financial_Summary.sql) | One-row executive KPI summary |
| [09_Management_Insights.sql](Educational_Institution_Financial_Analysis_SQL_Project/SQL/09_Management_Insights.sql) | Evidence-based management insights, each generated by its own query |

## Dataset

| Table | Records | Description |
|---|---:|---|
| [`transactions_clean.csv`](Educational_Institution_Financial_Analysis_SQL_Project/transactions_clean.csv) | 660 | Revenue and expense transactions by month, department, category and GL code |
| [`budget_clean.csv`](Educational_Institution_Financial_Analysis_SQL_Project/budget_clean.csv) | 660 | Monthly departmental budgets by transaction type and account category |
| [`fee_collection_clean.csv`](Educational_Institution_Financial_Analysis_SQL_Project/fee_collection_clean.csv) | 36 | Monthly fee invoicing, collection, outstanding balances and enrolment |

## Results in SSMS

Executive KPI summary (script 08):

![Executive KPI summary in SSMS](Educational_Institution_Financial_Analysis_SQL_Project/KPI.png)

Departmental revenue, expenses and operating surplus (script 04):

![Departmental financial performance in SSMS](Educational_Institution_Financial_Analysis_SQL_Project/revenue_Expenses_by_department.png)

Annual departmental budget vs actual (script 05):

![Budget status by department in SSMS](Educational_Institution_Financial_Analysis_SQL_Project/budget_status.png)

Monthly fee collection (script 06):

![Monthly fee collection in SSMS](Educational_Institution_Financial_Analysis_SQL_Project/fee_collection_clean.png)

## Techniques demonstrated

- Filtering and aggregation with `WHERE`, `GROUP BY`, `ORDER BY`
- Conditional aggregation with `CASE`; null handling with `COALESCE` / `NULLIF`
- Common Table Expressions (CTEs), pre-aggregated before `LEFT JOIN` / `CROSS JOIN` to avoid row multiplication
- Window functions: `RANK()`, `LAG()`, cumulative `SUM() OVER (...)`, share-of-total percentages
- Variance and attainment analysis with a stated sign convention
- Data-quality validation and reconciliation checks
- Management-oriented financial interpretation

## Calculation definitions

- **Operating surplus** = Total revenue − Total expenses
- **Surplus margin** = Operating surplus ÷ Total revenue × 100
- **Budget variance** = Approved expense budget − Actual expenses (negative = overspending)
- **Revenue attainment** = Actual revenue ÷ Revenue budget × 100
- **Fee collection rate** = Fees collected ÷ Fees invoiced × 100

## Repository structure

```text
sql_educational_Institution_financial_performance/
├── README.md
├── LICENSE
├── images/
│   └── ambike-international-school-dashboard.svg
└── Educational_Institution_Financial_Analysis_SQL_Project/
    ├── README.md
    ├── START_HERE.txt
    ├── transactions_clean.csv
    ├── budget_clean.csv
    ├── fee_collection_clean.csv
    ├── KPI.png
    ├── revenue_Expenses_by_department.png
    ├── budget_status.png
    ├── fee_collection_clean.png
    └── SQL/
        ├── 00_Create_Database_and_Load_Data.sql
        ├── 01_Data_Overview_and_Validation.sql
        ├── ...
        └── 09_Management_Insights.sql
```

## Limitations

- The dataset is synthetic; results demonstrate method, not a real school's finances.
- Departmental results reflect revenue/expenses recorded directly against each department; shared overhead allocations may affect comparisons.
- The scripts do not establish audit assurance or statutory financial statement compliance.

## Author

**Saheed Ambali F.** — Financial Analyst | Data Analyst | Financial Reporting Accountant (ACA, FMVA®, BIDA®)

- Portfolio: https://ambali-saheed.vercel.app
- LinkedIn: https://www.linkedin.com/in/saheed-ambali/
- This project on the portfolio: https://ambali-saheed.vercel.app/#projects (project 03)
