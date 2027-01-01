/*
PROJECT: Educational Institution Financial Performance Analysis – FY 2025
SCRIPT: 05 - Budget vs Actual Analysis
PLATFORM: Microsoft SQL Server (SSMS 22)

VARIANCE CONVENTION:
Budget variance = Approved budget - Actual expenditure.
Positive variance = underspending (favourable against budget).
Negative variance = overspending (unfavourable against budget).
*/

-- 1. Monthly budget vs actual by department.
WITH Budget_Summary AS (
    SELECT
        financial_month,
        department,
        SUM(budget_amount_ngn) AS approved_budget
    FROM dbo.budget_clean
    WHERE transaction_type = 'Expense'
    GROUP BY
        financial_month,
        department
),
Actual_Summary AS (
    SELECT
        financial_month,
        department,
        SUM(amount_ngn) AS actual_expenses
    FROM dbo.transactions_clean
    WHERE transaction_type = 'Expense'
    GROUP BY
        financial_month,
        department
)
SELECT
    B.financial_month,
    B.department,
    B.approved_budget,
    COALESCE(A.actual_expenses, 0) AS actual_expenses,

    B.approved_budget
        - COALESCE(A.actual_expenses, 0) AS budget_variance,

    ROUND(
        100.0 * (
            B.approved_budget - COALESCE(A.actual_expenses, 0)
        ) / NULLIF(B.approved_budget, 0),
        2
    ) AS variance_percentage,

    CASE
        WHEN B.approved_budget > COALESCE(A.actual_expenses, 0)
            THEN 'Underspending'
        WHEN B.approved_budget < COALESCE(A.actual_expenses, 0)
            THEN 'Overspending'
        ELSE 'On Budget'
    END AS budget_status

FROM Budget_Summary AS B
LEFT JOIN Actual_Summary AS A
    ON B.financial_month = A.financial_month
    AND B.department = A.department
ORDER BY
    B.financial_month,
    B.department;


-- 2. Annual departmental budget vs actual.
WITH Budget_Summary AS (
    SELECT
        department,
        SUM(budget_amount_ngn) AS annual_budget
    FROM dbo.budget_clean
    WHERE transaction_type = 'Expense'
    GROUP BY department
),
Actual_Summary AS (
    SELECT
        department,
        SUM(amount_ngn) AS actual_expenses
    FROM dbo.transactions_clean
    WHERE transaction_type = 'Expense'
    GROUP BY department
)
SELECT
    B.department,
    B.annual_budget,
    COALESCE(A.actual_expenses, 0) AS actual_expenses,

    B.annual_budget
        - COALESCE(A.actual_expenses, 0) AS budget_variance,

    ROUND(
        100.0 * (
            B.annual_budget - COALESCE(A.actual_expenses, 0)
        ) / NULLIF(B.annual_budget, 0),
        2
    ) AS variance_percentage,

    CASE
        WHEN A.actual_expenses IS NULL
            THEN 'No Actuals'
        WHEN B.annual_budget > A.actual_expenses
            THEN 'Underspending'
        WHEN B.annual_budget < A.actual_expenses
            THEN 'Overspending'
        ELSE 'On Budget'
    END AS budget_status

FROM Budget_Summary AS B
LEFT JOIN Actual_Summary AS A
    ON B.department = A.department
ORDER BY budget_variance ASC;
