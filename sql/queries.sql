

-- =====================================
-- 01_user_transaction_summary
-- =====================================

-- JOIN: Connect users with their transaction activity
SELECT
    u.user_id,
    u.county,
    u.acquisition_channel,
    COUNT(t.txn_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_spend,
    ROUND(AVG(t.amount), 2) AS average_transaction
FROM users u
LEFT JOIN transactions t
    ON u.user_id = t.user_id
GROUP BY
    u.user_id, u.county, u.acquisition_channel
ORDER BY total_spend DESC;


-- =====================================
-- 02_county_performance
-- =====================================

-- GROUP BY: Compare transaction performance by county
SELECT
    u.county,
    COUNT(DISTINCT u.user_id) AS registered_users,
    COUNT(DISTINCT t.user_id) AS active_users,
    COUNT(t.txn_id) AS transactions,
    ROUND(SUM(t.amount), 2) AS transaction_value
FROM users u
LEFT JOIN transactions t
    ON u.user_id = t.user_id
GROUP BY u.county
ORDER BY transaction_value DESC;


-- =====================================
-- 03_high_value_counties
-- =====================================

-- HAVING: Identify counties with at least KES 2 million
SELECT
    u.county,
    COUNT(t.txn_id) AS transactions,
    ROUND(SUM(t.amount), 2) AS transaction_value
FROM users u
JOIN transactions t
    ON u.user_id = t.user_id
GROUP BY u.county
HAVING SUM(t.amount) >= 2000000
ORDER BY transaction_value DESC;


-- =====================================
-- 04_monthly_performance
-- =====================================

-- Monthly trend analysis
SELECT
    strftime('%Y-%m', t.txn_date) AS month,
    COUNT(t.txn_id) AS transactions,
    COUNT(DISTINCT t.user_id) AS active_users,
    ROUND(SUM(t.amount), 2) AS transaction_value,
    ROUND(AVG(t.amount), 2) AS average_transaction
FROM transactions t
GROUP BY strftime('%Y-%m', t.txn_date)
ORDER BY month;


-- =====================================
-- 05_product_ranking
-- =====================================

-- WINDOW FUNCTION: Rank products by transaction value
SELECT
    product,
    COUNT(txn_id) AS transactions,
    ROUND(SUM(amount), 2) AS transaction_value,
    RANK() OVER (
        ORDER BY SUM(amount) DESC
    ) AS revenue_rank
FROM transactions
GROUP BY product
ORDER BY revenue_rank;


-- =====================================
-- 06_acquisition_performance
-- =====================================

-- Compare acquisition channels and user activation
SELECT
    u.acquisition_channel,
    COUNT(DISTINCT u.user_id) AS registered_users,
    COUNT(DISTINCT t.user_id) AS active_users,
    ROUND(
        100.0 * COUNT(DISTINCT t.user_id) /
        COUNT(DISTINCT u.user_id), 2
    ) AS activation_rate_pct,
    ROUND(SUM(t.amount), 2) AS transaction_value
FROM users u
LEFT JOIN transactions t
    ON u.user_id = t.user_id
GROUP BY u.acquisition_channel
ORDER BY activation_rate_pct DESC;
