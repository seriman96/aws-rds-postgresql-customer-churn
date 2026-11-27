
-- =====================================================
-- Project: AWS RDS PostgreSQL - Customer Churn Database
-- File: insert_sample_data.sql
-- Purpose: Insert sample customer records
-- =====================================================

INSERT INTO public.customers (
    full_name,
    email,
    monthly_charges,
    contract_type,
    churned
)
VALUES
    ('John Smith', 'john@example.com', 75.50, 'Monthly', TRUE),
    ('Sarah Johnson', 'sarah@example.com', 55.00, 'Annual', FALSE),
    ('Michael Brown', 'michael@example.com', 89.99, 'Monthly', TRUE),
    ('Emily Davis', 'emily@example.com', 45.00, 'Two-Year', FALSE),
    ('David Wilson', 'david@example.com', 110.00, 'Monthly', TRUE),
    ('Linda Martin', 'linda@example.com', 65.50, 'Annual', FALSE),
    ('James Taylor', 'james@example.com', 95.00, 'Monthly', TRUE),
    ('Patricia Moore', 'patricia@example.com', 50.00, 'Two-Year', FALSE);

-- Verify inserted customer records
SELECT
    customer_id,
    full_name,
    email,
    monthly_charges,
    contract_type,
    churned
FROM public.customers
ORDER BY customer_id;

-- =====================================================
-- End of script
-- =====================================================

