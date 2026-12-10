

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
-- active user = has at least one valid post-signup transaction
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

-- WINDOW FUNCTION: Rank products by transaction value (RANK over grouped SUM)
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


-- =====================================
-- 07_cohort_retention
-- =====================================

-- WINDOW FUNCTION + COHORT: Monthly signup cohort retention
-- Cohort = month of first transaction (proxy for activation month)
-- Retained = made a transaction in month N after cohort month
WITH first_txn AS (
    SELECT
        user_id,
        MIN(strftime('%Y-%m', txn_date)) AS cohort_month
    FROM transactions
    GROUP BY user_id
),
activity AS (
    SELECT
        t.user_id,
        f.cohort_month,
        strftime('%Y-%m', t.txn_date) AS activity_month
    FROM transactions t
    JOIN first_txn f ON t.user_id = f.user_id
),
cohort_index AS (
    SELECT
        cohort_month,
        activity_month,
        (CAST(strftime('%Y', activity_month) AS INTEGER)
           - CAST(strftime('%Y', cohort_month) AS INTEGER)) * 12
        + (CAST(strftime('%m', activity_month) AS INTEGER)
           - CAST(strftime('%m', cohort_month) AS INTEGER)) AS month_number,
        COUNT(DISTINCT user_id) AS retained_users
    FROM activity
    GROUP BY cohort_month, activity_month
),
cohort_size AS (
    SELECT cohort_month, COUNT(DISTINCT user_id) AS cohort_users
    FROM first_txn
    GROUP BY cohort_month
)
SELECT
    c.cohort_month,
    s.cohort_users,
    c.month_number,
    c.retained_users,
    ROUND(100.0 * c.retained_users / s.cohort_users, 2) AS retention_pct
FROM cohort_index c
JOIN cohort_size s ON c.cohort_month = s.cohort_month
ORDER BY c.cohort_month, c.month_number;
