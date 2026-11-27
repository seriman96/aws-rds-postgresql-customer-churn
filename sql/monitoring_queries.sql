
-- =====================================================
-- Project: AWS RDS PostgreSQL - Customer Churn Database
-- File: monitoring_queries.sql
-- Purpose: Monitor PostgreSQL database activity
-- =====================================================

-- 1. Database transaction statistics
SELECT
    datname,
    numbackends,
    xact_commit,
    xact_rollback,
    deadlocks,
    conflicts
FROM pg_stat_database
WHERE datname = 'customer_churn';

-- 2. Table scan and row statistics
SELECT
    relname,
    seq_scan,
    idx_scan,
    n_live_tup,
    n_dead_tup
FROM pg_stat_user_tables
WHERE relname = 'customers';

-- 3. Index usage statistics
SELECT
    indexrelname,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes
WHERE relname = 'customers'
ORDER BY indexrelname;

-- 4. Database cache hit ratio
SELECT
    datname,
    ROUND(
        100.0 * blks_hit /
        NULLIF(blks_hit + blks_read, 0),
        2
    ) AS cache_hit_ratio
FROM pg_stat_database
WHERE datname = 'customer_churn';

-- 5. Active database connections
SELECT
    pid,
    usename,
    application_name,
    client_addr,
    state,
    wait_event_type,
    wait_event
FROM pg_stat_activity
WHERE datname = 'customer_churn'
ORDER BY backend_start;

-- 6. Connection counts by user and state
SELECT
    usename,
    state,
    COUNT(*) AS connection_count
FROM pg_stat_activity
WHERE datname = 'customer_churn'
GROUP BY usename, state
ORDER BY usename, state;

-- =====================================================
-- End of script
-- =====================================================

