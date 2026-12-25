
-- Query 1: Top 5 Funds by AUM

SELECT
    amfi_code,
    scheme_name,
    aum_crore
FROM fact_performance
ORDER BY aum_crore DESC
LIMIT 5;


-- Query 2: Average NAV per Month

SELECT
    strftime('%Y-%m', date) AS month,
    ROUND(AVG(nav), 2) AS average_nav
FROM fact_nav
GROUP BY strftime('%Y-%m', date)
ORDER BY month;


-- Query 3: Top 10 Funds by 3-Year Returns

SELECT scheme_name, return_3yr_pct
FROM fact_performance
ORDER BY return_3yr_pct DESC
LIMIT 10;


-- Query 4: Fund House-wise Total AUM

SELECT
    fund_house,
    ROUND(SUM(aum_crore), 2) AS total_aum
FROM fact_aum
GROUP BY fund_house
ORDER BY total_aum DESC;


-- Query 5: Average Expense Ratio by Category

SELECT
    category,
    ROUND(AVG(expense_ratio_pct), 2) AS avg_expense_ratio
FROM dim_fund
GROUP BY category
ORDER BY avg_expense_ratio DESC;


-- Query 6: Transaction Type Analysis

SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount_inr) AS total_amount
FROM fact_transactions
GROUP BY transaction_type
ORDER BY total_amount DESC;


-- Query 7: State-wise Investor Transactions

SELECT
    state,
    COUNT(*) AS total_transactions,
    SUM(amount_inr) AS total_investment
FROM fact_transactions
GROUP BY state
ORDER BY total_investment DESC
LIMIT 10;


-- Query 8: Risk Category-wise Average Returns

SELECT
    d.risk_category,
    ROUND(AVG(p.return_3yr_pct), 2) AS avg_3yr_return
FROM dim_fund d
JOIN fact_performance p
ON d.amfi_code = p.amfi_code
GROUP BY d.risk_category
ORDER BY avg_3yr_return DESC;


-- Query 9: Monthly Transaction Analysis

SELECT
    strftime('%Y-%m', transaction_date) AS month,
    COUNT(*) AS total_transactions,
    SUM(amount_inr) AS total_amount
FROM fact_transactions
GROUP BY month
ORDER BY month;


-- Query 10: Top 10 Funds by Sharpe Ratio

SELECT
    scheme_name,
    sharpe_ratio,
    return_3yr_pct
FROM fact_performance
WHERE sharpe_ratio IS NOT NULL
ORDER BY sharpe_ratio DESC
LIMIT 10;

