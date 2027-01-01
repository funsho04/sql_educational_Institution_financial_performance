/*
PROJECT: Educational Institution Financial Performance Analysis – FY 2025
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
