
-- Customer Churn Database: Performance Analysis
-- Read-only queries for examining query plans and database performance.

-- 1. Examine lookup performance by email.
EXPLAIN ANALYZE
SELECT *
FROM public.customers
WHERE email = 'alice.johnson@example.com';

-- 2. Examine filtering by contract type and churn status.
EXPLAIN ANALYZE
SELECT *
FROM public.customers
WHERE contract_type = 'Month-to-month'
  AND churned = true;

-- 3. Summarize churn by contract type.
SELECT
    contract_type,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churned = true) AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE churned = true)
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percent
FROM public.customers
GROUP BY contract_type
ORDER BY churn_rate_percent DESC;

-- 4. Check the database cache hit ratio.
SELECT
    datname,
    ROUND(
        100.0 * blks_hit / NULLIF(blks_hit + blks_read, 0),
        2
    ) AS cache_hit_ratio_percent
FROM pg_stat_database
WHERE datname = current_database();

-- 5. Review index usage for the customers table.
SELECT
    indexrelname AS index_name,
    idx_scan AS index_scans,
    idx_tup_read AS index_tuples_read,
    idx_tup_fetch AS index_tuples_fetched
FROM pg_stat_user_indexes
WHERE schemaname = 'public'
  AND relname = 'customers'
ORDER BY indexrelname;

