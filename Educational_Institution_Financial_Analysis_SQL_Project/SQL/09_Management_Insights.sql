/*
PROJECT: Ambike International School Financial Performance Analysis – FY 2025
SCRIPT: 09 - Management Insights
PLATFORM: Microsoft SQL Server (SSMS 22)

PURPOSE:
Generate the headline management observations directly from the data,
so every insight below is evidenced by a query result rather than typed
figures. Run scripts 01-08 first for the supporting detail.

IMPORTANT:
These are management interpretations of the synthetic project dataset,
not audited financial statements or assurance conclusions. Operating
surplus is a management measure, not audited net profit. Fee collection
is a separate operational measure and is not added to transaction
revenue, to avoid double counting.
*/

-- 1. Headline financial position.
SELECT
    SUM(CASE WHEN transaction_type = 'Revenue'
             THEN amount_ngn ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN transaction_type = 'Expense'
             THEN amount_ngn ELSE 0 END) AS total_expenses,
    SUM(CASE WHEN transaction_type = 'Revenue'
             THEN amount_ngn ELSE -amount_ngn END) AS operating_surplus,
    ROUND(
        100.0 * SUM(CASE WHEN transaction_type = 'Revenue'
                         THEN amount_ngn ELSE -amount_ngn END)
        / NULLIF(SUM(CASE WHEN transaction_type = 'Revenue'
                          THEN amount_ngn ELSE 0 END), 0), 2
    ) AS surplus_margin_percentage
FROM dbo.transactions_clean;
-- Insight: Revenue ₦630,172,000; expenses ₦431,177,000; operating
-- surplus ₦198,995,000, a 31.58% surplus margin.


-- 2. Budget performance: revenue attainment and expense variance.
SELECT
    (SELECT SUM(budget_amount_ngn) FROM dbo.budget_clean
     WHERE transaction_type = 'Revenue') AS revenue_budget,
    (SELECT SUM(amount_ngn) FROM dbo.transactions_clean
     WHERE transaction_type = 'Revenue') AS actual_revenue,
    (SELECT SUM(budget_amount_ngn) FROM dbo.budget_clean
     WHERE transaction_type = 'Expense') AS expense_budget,
    (SELECT SUM(amount_ngn) FROM dbo.transactions_clean
     WHERE transaction_type = 'Expense') AS actual_expenses;
-- Insight: Revenue reached 100.96% of its ₦624,195,000 budget, while
-- expenses exceeded the ₦428,805,000 budget by ₦2,372,000 (0.55%).


-- 3. Largest departmental contributor and departmental surpluses.
SELECT
    department,
    SUM(CASE WHEN transaction_type = 'Revenue'
             THEN amount_ngn ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN transaction_type = 'Expense'
             THEN amount_ngn ELSE 0 END) AS total_expenses,
    SUM(CASE WHEN transaction_type = 'Revenue'
             THEN amount_ngn ELSE -amount_ngn END) AS operating_surplus
FROM dbo.transactions_clean
GROUP BY department
ORDER BY operating_surplus DESC;
-- Insight: Primary School is the largest revenue contributor and records
-- the highest departmental operating surplus. Junior Secondary and Senior
-- Secondary also record positive surpluses. Administration records
-- expenditure without separately recorded revenue and ICT & E-Learning
-- records expenditure above its recorded revenue; both should be read in
-- the context of shared institutional overheads and cost allocation.


-- 4. Months above and below expense budget, and the worst month.
WITH Monthly AS (
    SELECT
        B.financial_month,
        SUM(B.budget_amount_ngn) AS expense_budget,
        (SELECT SUM(T.amount_ngn) FROM dbo.transactions_clean AS T
         WHERE T.financial_month = B.financial_month
           AND T.transaction_type = 'Expense') AS actual_expenses
    FROM dbo.budget_clean AS B
    WHERE B.transaction_type = 'Expense'
    GROUP BY B.financial_month
)
SELECT
    SUM(CASE WHEN actual_expenses > expense_budget THEN 1 ELSE 0 END)
        AS months_over_budget,
    SUM(CASE WHEN actual_expenses < expense_budget THEN 1 ELSE 0 END)
        AS months_under_budget,
    MIN(expense_budget - actual_expenses) AS worst_monthly_variance
FROM Monthly;
-- Insight: Expenditure exceeded budget in eight months and was below
-- budget in four, so monthly cost monitoring needs tightening despite
-- the strong annual surplus. June recorded the largest overspend
-- (₦1,677,000); see script 07 for the month-by-month detail. The school
-- still recorded a positive operating surplus in every month.


-- 5. Biggest expense variance driver by account category.
WITH Budget_Summary AS (
    SELECT account_category, SUM(budget_amount_ngn) AS category_budget
    FROM dbo.budget_clean
    WHERE transaction_type = 'Expense'
    GROUP BY account_category
),
Actual_Summary AS (
    SELECT account_category, SUM(amount_ngn) AS actual_expenses
    FROM dbo.transactions_clean
    WHERE transaction_type = 'Expense'
    GROUP BY account_category
)
SELECT
    B.account_category,
    B.category_budget,
    A.actual_expenses,
    B.category_budget - A.actual_expenses AS budget_variance
FROM Budget_Summary AS B
INNER JOIN Actual_Summary AS A
    ON B.account_category = A.account_category
ORDER BY budget_variance ASC;
-- Insight: Staff Salaries overspent by ₦2,190,000 — almost the entire
-- ₦2,372,000 annual overspend — making payroll the first place to look
-- for cost control. Administrative Expenses and Utilities were the only
-- categories materially under budget.


-- 6. Fee collection by department.
SELECT
    department,
    SUM(fees_invoiced_ngn) AS fees_invoiced,
    SUM(fees_collected_ngn) AS fees_collected,
    SUM(outstanding_fees_ngn) AS outstanding_fees,
    ROUND(
        100.0 * SUM(fees_collected_ngn)
        / NULLIF(SUM(fees_invoiced_ngn), 0), 2
    ) AS collection_rate_percentage
FROM dbo.fee_collection_clean
GROUP BY department
ORDER BY collection_rate_percentage DESC;
-- Insight: Overall collection was 87.46% (₦589,324,000 of ₦673,854,000),
-- leaving ₦84,530,000 outstanding — the clearest opportunity for stronger
-- collection follow-up. Junior Secondary collected best (89.36%), ahead
-- of Primary School (86.63%) and Senior Secondary (86.47%). May recorded
-- the highest monthly outstanding balance (₦10,245,000).
