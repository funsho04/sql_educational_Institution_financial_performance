/*
PROJECT: Ambike International School Financial Performance Analysis – FY 2025
SCRIPT: 02 - Budget Analysis
PLATFORM: Microsoft SQL Server (SSMS 22)
*/

-- 1. Monthly revenue budget.
SELECT
    financial_month,
    SUM(budget_amount_ngn) AS total_revenue_budget
FROM dbo.budget_clean
WHERE transaction_type = 'Revenue'
GROUP BY financial_month
ORDER BY financial_month;


-- 2. Annual revenue budget.
SELECT
    SUM(budget_amount_ngn) AS yearly_revenue_budget
FROM dbo.budget_clean
WHERE transaction_type = 'Revenue';


-- 3. Monthly expense budget.
SELECT
    financial_month,
    SUM(budget_amount_ngn) AS total_expense_budget
FROM dbo.budget_clean
WHERE transaction_type = 'Expense'
GROUP BY financial_month
ORDER BY financial_month;


-- 4. Annual expense budget.
SELECT
    SUM(budget_amount_ngn) AS yearly_expense_budget
FROM dbo.budget_clean
WHERE transaction_type = 'Expense';


-- 5. Monthly revenue budget vs expense budget and budgeted surplus.
SELECT
    financial_month,
    SUM(CASE WHEN transaction_type = 'Revenue'
             THEN budget_amount_ngn ELSE 0 END) AS revenue_budget,
    SUM(CASE WHEN transaction_type = 'Expense'
             THEN budget_amount_ngn ELSE 0 END) AS expense_budget,
    SUM(CASE WHEN transaction_type = 'Revenue'
             THEN budget_amount_ngn ELSE -budget_amount_ngn END) AS budgeted_surplus
FROM dbo.budget_clean
GROUP BY financial_month
ORDER BY financial_month;
