/*
PROJECT: Ambike International School Financial Performance Analysis – FY 2025
SCRIPT: 07 - Monthly Financial Performance
PLATFORM: Microsoft SQL Server (SSMS 22)

NOTE:
This query combines monthly transaction, budget and fee summaries.
Each source is aggregated to month level before joining to avoid
multiplying rows across the source tables.
*/

WITH Monthly_Actual AS (
    SELECT
        financial_month,

        SUM(CASE
            WHEN transaction_type = 'Revenue'
            THEN amount_ngn ELSE 0
        END) AS total_revenue,

        SUM(CASE
            WHEN transaction_type = 'Expense'
            THEN amount_ngn ELSE 0
        END) AS total_expenses

    FROM dbo.transactions_clean
    GROUP BY financial_month
),
Monthly_Budget AS (
    SELECT
        financial_month,
        SUM(budget_amount_ngn) AS expense_budget
    FROM dbo.budget_clean
    WHERE transaction_type = 'Expense'
    GROUP BY financial_month
),
Monthly_Fees AS (
    SELECT
        financial_month,
        SUM(fees_invoiced_ngn) AS fees_invoiced,
        SUM(fees_collected_ngn) AS fees_collected,
        SUM(outstanding_fees_ngn) AS outstanding_fees
    FROM dbo.fee_collection_clean
    GROUP BY financial_month
)
SELECT
    A.financial_month,
    A.total_revenue,
    A.total_expenses,

    A.total_revenue - A.total_expenses AS operating_surplus,

    ROUND(
        100.0 * (A.total_revenue - A.total_expenses)
        / NULLIF(A.total_revenue, 0),
        2
    ) AS surplus_margin_percentage,

    B.expense_budget,

    B.expense_budget - A.total_expenses AS budget_variance,

    F.fees_invoiced,
    F.fees_collected,
    F.outstanding_fees,

    ROUND(
        100.0 * F.fees_collected
        / NULLIF(F.fees_invoiced, 0),
        2
    ) AS collection_rate_percentage,

    SUM(A.total_revenue - A.total_expenses) OVER (
        ORDER BY A.financial_month
    ) AS cumulative_operating_surplus,

    A.total_revenue - LAG(A.total_revenue) OVER (
        ORDER BY A.financial_month
    ) AS revenue_change_vs_prior_month,

    A.total_expenses - LAG(A.total_expenses) OVER (
        ORDER BY A.financial_month
    ) AS expense_change_vs_prior_month

FROM Monthly_Actual AS A
LEFT JOIN Monthly_Budget AS B
    ON A.financial_month = B.financial_month
LEFT JOIN Monthly_Fees AS F
    ON A.financial_month = F.financial_month
ORDER BY A.financial_month;
