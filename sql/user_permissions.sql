
-- =====================================================
-- Project: AWS RDS PostgreSQL - Customer Churn Database
-- File: user_permissions.sql
-- Purpose: Configure read-only database access
-- =====================================================

-- Create a dedicated login role
CREATE ROLE churn_reader LOGIN;

-- Allow connection to the database
GRANT CONNECT ON DATABASE customer_churn
TO churn_reader;

-- Allow access to the public schema
GRANT USAGE ON SCHEMA public
TO churn_reader;

-- Grant read-only access to the customers table
GRANT SELECT ON TABLE public.customers
TO churn_reader;

-- =====================================================
-- Verify role existence
-- =====================================================

SELECT rolname
FROM pg_roles
WHERE rolname = 'churn_reader';

-- =====================================================
-- Verify table permissions
-- =====================================================

SELECT
    grantee,
    privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name = 'customers'
  AND grantee = 'churn_reader';

-- =====================================================
-- End of script
-- =====================================================

