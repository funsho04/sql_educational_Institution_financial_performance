# Educational Institution Financial Performance Analysis – FY 2025

## Project overview

This project demonstrates an end-to-end financial data analysis workflow using Microsoft SQL Server and SQL Server Management Studio (SSMS 22). It analyses an educational institution's FY 2025 transaction, budget and fee collection data to support management reporting and financial decision-making.

**Data notice:** The dataset is synthetic and created for educational and portfolio demonstration purposes. It does not represent an actual institution or real financial records.

## Business objectives

- Analyse institutional revenue and expenditure.
- Evaluate departmental financial performance.
- Compare actual expenditure with approved budgets.
- Assess fee invoicing, collection and outstanding balances.
- Produce monthly and executive-level financial summaries.
- Translate query results into management observations.

## Technology

- Microsoft SQL Server
- SQL Server Management Studio 22
- T-SQL
- Excel / CSV for source data preparation
- Power BI is a separate visualisation component of the wider portfolio project.

## Dataset tables

| Table | Expected records | Description |
|---|---:|---|
| `transactions_clean` | 660 | Revenue and expense transactions |
| `budget_clean` | 660 | Monthly departmental budgets by transaction type and account category |
| `fee_collection_clean` | 36 | Monthly fee invoicing, collection and outstanding balances |

The scripts expect these tables to be available in the current SQL Server database under the `dbo` schema. If your tables use another schema, update the schema prefix in the scripts.

## Repository structure

```text
Educational-Institution-Financial-Analysis/
├── SQL/
│   ├── 01_Data_Overview_and_Validation.sql
│   ├── 02_Budget_Analysis.sql
│   ├── 03_Revenue_and_Expenditure_Analysis.sql
│   ├── 04_Departmental_Financial_Performance.sql
│   ├── 05_Budget_vs_Actual_Analysis.sql
│   ├── 06_Fee_Collection_Analysis.sql
│   ├── 07_Monthly_Financial_Performance.sql
│   ├── 08_Executive_Financial_Summary.sql
│   └── 09_Management_Insights.sql
├── Dataset/
├── Results/
└── README.md
```

## Execution order

Run the scripts in numerical order in SSMS 22:

1. Data overview and validation
2. Budget analysis
3. Revenue and expenditure analysis
4. Departmental financial performance
5. Budget vs actual analysis
6. Fee collection analysis
7. Monthly financial performance
8. Executive financial summary
9. Management insights

The scripts are analytical queries and do not create, alter or delete source tables.

## Key financial results

The current validated project results are:

| Metric | Result |
|---|---:|
| Total revenue | ₦630,172,000 |
| Total expenses | ₦431,177,000 |
| Operating surplus | ₦198,995,000 |
| Surplus margin | 31.58% |
| Approved expense budget | ₦428,805,000 |
| Budget variance (budget less actual) | -₦2,372,000 |
| Fees invoiced | ₦673,854,000 |
| Fees collected | ₦589,324,000 |
| Outstanding fees | ₦84,530,000 |
| Fee collection rate | 87.46% |

**Interpretation:** A negative budget variance indicates overspending. The institution's actual expenses exceeded its approved expense budget by approximately 0.55%.

Fee collection information is reported separately from transaction revenue. Fee collection totals are not added to ledger revenue, because doing so could double count amounts already recognised in the transaction records.

## Selected management observations

- The institution generated an operating surplus of ₦198.995 million, representing a 31.58% surplus margin.
- Actual expenses exceeded the approved expense budget by ₦2.372 million.
- Primary School was the largest departmental revenue contributor.
- Eight months recorded expenditure above budget; four months were below budget.
- Outstanding fees totalled ₦84.530 million, representing an opportunity for improved collection follow-up.
- Administration and ICT expenditure should be considered in the context of shared institutional overheads and the institution's cost-allocation approach.

All observations should be checked against the executed query outputs before being used in formal reporting.

## Analytical techniques demonstrated

- Filtering and aggregation with `WHERE`, `GROUP BY` and `ORDER BY`
- Conditional aggregation using `CASE`
- Common Table Expressions (CTEs)
- `LEFT JOIN` and `CROSS JOIN`
- Null handling with `COALESCE` and `NULLIF`
- Percentage and variance calculations
- Data-quality checks and reconciliation
- Management-oriented financial interpretation

## Important calculation definitions

- **Operating surplus** = Total revenue − Total expenses.
- **Surplus margin** = Operating surplus ÷ Total revenue × 100.
- **Budget variance** = Approved expense budget − Actual expenses.
- **Fee collection rate** = Fees collected ÷ Fees invoiced × 100.

Operating surplus is a management measure calculated from the supplied transaction data. It should not be described as audited net profit.

## Limitations

- The dataset is synthetic.
- The analysis depends on the accuracy and completeness of the supplied cleaned tables.
- Departmental results reflect the revenue and expenses directly recorded against each department. Shared overhead allocations may affect comparisons.
- The fee collection summary is a separate operational dataset and is not assumed to be an additional revenue ledger.
- The scripts do not establish audit assurance or statutory financial statement compliance.

## Author

**Saheed Ambali F.**  
Financial Analysis | Data Analytics | SQL | Power BI

## Suggested portfolio description

SQL Server financial analysis of a synthetic educational institution's FY 2025 data. The project uses T-SQL to validate records, analyse revenue and expenditure, assess departmental performance, evaluate budget variances, and measure fee collection efficiency. The analysis produces management-oriented financial insights and supports a wider Power BI reporting project.
