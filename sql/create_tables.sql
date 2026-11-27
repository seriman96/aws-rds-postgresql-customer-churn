
-- =====================================================
-- Project: AWS RDS PostgreSQL - Customer Churn Database
-- File: create_tables.sql
-- Purpose: Create the customers table and its sequence
-- =====================================================

-- Create the sequence for automatic customer IDs
CREATE SEQUENCE public.customers_customer_id_seq;

-- Create the customers table
CREATE TABLE public.customers (
    customer_id INTEGER NOT NULL
        DEFAULT nextval('public.customers_customer_id_seq'::regclass),

    full_name VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL,

    monthly_charges NUMERIC(10,2),

    contract_type VARCHAR(30),

    churned BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP WITHOUT TIME ZONE
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT customers_pkey
        PRIMARY KEY (customer_id),

    CONSTRAINT customers_email_key
        UNIQUE (email)
);

-- Associate the sequence with the customer_id column
ALTER SEQUENCE public.customers_customer_id_seq
OWNED BY public.customers.customer_id;

-- =====================================================
-- End of script
-- =====================================================

