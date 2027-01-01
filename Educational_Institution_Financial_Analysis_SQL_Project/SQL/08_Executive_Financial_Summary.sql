/*
PROJECT: Ambike International School Financial Performance Analysis – FY 2025
SCRIPT: 08 - Executive Financial Summary
PLATFORM: Microsoft SQL Server (SSMS 22)

IMPORTANT:
Fee collection records are presented as a separate operational measure.
They are not added to transaction revenue because doing so could double count
revenue already recorded in the transaction ledger.
*/

WITH Financial_Summary AS (
    SELECT
        SUM(CASE
            WHEN transaction_type = 'Revenue'
            THEN amount_ngn ELSE 0
        END) AS total_revenue,

        SUM(CASE
            WHEN transaction_type = 'Expense'
            THEN amount_ngn ELSE 0
        END) AS total_expenses

    FROM dbo.transactions_clean
),
Budget_Summary AS (
    SELECT
        SUM(CASE WHEN transaction_type = 'Expense'
                 THEN budget_amount_ngn ELSE 0 END) AS expense_budget,
        SUM(CASE WHEN transaction_type = 'Revenue'
                 THEN budget_amount_ngn ELSE 0 END) AS revenue_budget
    FROM dbo.budget_clean
),
Fee_Summary AS (
    SELECT
        SUM(fees_invoiced_ngn) AS fees_invoiced,
        SUM(fees_collected_ngn) AS fees_collected,
        SUM(outstanding_fees_ngn) AS outstanding_fees
    FROM dbo.fee_collection_clean
)
SELECT
    F.total_revenue,
    F.total_expenses,

    F.total_revenue - F.total_expenses AS operating_surplus,

    ROUND(
        100.0 * (F.total_revenue - F.total_expenses)
        / NULLIF(F.total_revenue, 0),
        2
    ) AS surplus_margin_percentage,

    B.revenue_budget,

    ROUND(
        100.0 * F.total_revenue
        / NULLIF(B.revenue_budget, 0),
        2
    ) AS revenue_budget_attainment_percentage,

    B.expense_budget,

    B.expense_budget - F.total_expenses AS budget_variance,

    ROUND(
        100.0 * (B.expense_budget - F.total_expenses)
        / NULLIF(B.expense_budget, 0),
        2
    ) AS budget_variance_percentage,

    C.fees_invoiced,
    C.fees_collected,
    C.outstanding_fees,

    ROUND(
        100.0 * C.fees_collected
        / NULLIF(C.fees_invoiced, 0),
        2
    ) AS fee_collection_rate_percentage

FROM Financial_Summary AS F
CROSS JOIN Budget_Summary AS B
CROSS JOIN Fee_Summary AS C;
