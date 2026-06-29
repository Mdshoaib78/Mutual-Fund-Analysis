-- 1. Total number of funds
SELECT COUNT(DISTINCT amfi_code)
FROM fact_nav;

-- 2. Average NAV
SELECT AVG(nav)
FROM fact_nav;

-- 3. Maximum NAV
SELECT MAX(nav)
FROM fact_nav;

-- 4. Minimum NAV
SELECT MIN(nav)
FROM fact_nav;

-- 5. Total Transactions
SELECT COUNT(*)
FROM fact_transactions;

-- 6. Average Transaction Amount
SELECT AVG(amount_inr)
FROM fact_transactions;

-- 7. Transactions by Type
SELECT transaction_type,
COUNT(*)
FROM fact_transactions
GROUP BY transaction_type;

-- 8. Average Expense Ratio
SELECT AVG(expense_ratio_pct)
FROM fact_performance;

-- 9. Top 5 Funds by AUM
SELECT amfi_code,
aum_crore
FROM fact_performance
ORDER BY aum_crore DESC
LIMIT 5;

-- 10. Highest 5-Year Returns
SELECT scheme_name,
return_5yr_pct
FROM fact_performance
ORDER BY return_5yr_pct DESC
LIMIT 5;