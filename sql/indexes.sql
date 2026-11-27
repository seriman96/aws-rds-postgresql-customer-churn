
-- =====================================================
-- Project: AWS RDS PostgreSQL - Customer Churn Database
-- File: indexes.sql
-- Purpose: Create and inspect database indexes
-- =====================================================

-- Primary key and unique email indexes are
-- automatically created by the table constraints.

-- Index on customer churn status
CREATE INDEX IF NOT EXISTS idx_customers_churned
ON public.customers(churned);

-- Composite index on contract type and churn status
CREATE INDEX IF NOT EXISTS idx_customers_contract_churn
ON public.customers(contract_type, churned);

-- =====================================================
-- Display all indexes on the customers table
-- =====================================================

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
  AND tablename = 'customers'
ORDER BY indexname;

-- =====================================================
-- Inspect index usage statistics
-- =====================================================

SELECT
    indexrelname,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes
WHERE relname = 'customers'
ORDER BY indexrelname;

-- =====================================================
-- End of script
-- =====================================================

