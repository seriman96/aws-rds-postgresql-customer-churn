# AWS RDS PostgreSQL – Customer Churn Database

## Project Overview

This project demonstrates hands-on experience administering a PostgreSQL database hosted on Amazon Relational Database Service (Amazon RDS).

The project uses a customer churn dataset to practise database administration, access control, query optimization, backup and recovery, and cloud-based monitoring.

## Technology Stack

- Amazon Web Services (AWS)
- Amazon RDS
- PostgreSQL 18
- AWS VPC and Security Groups
- Amazon CloudWatch
- Amazon SNS
- PostgreSQL CLI (`psql`)
- SQL

## Project Objectives

- Deploy and connect to a PostgreSQL database hosted on AWS RDS.
- Create database tables and manage customer records.
- Implement database roles and access permissions.
- Create and investigate database indexes.
- Analyse SQL execution plans and database statistics.
- Perform manual database snapshots and restoration testing.
- Configure CloudWatch monitoring and storage alarms.
- Practise database security and operational administration.

## Database Implementation

Created a `customers` table containing:

- Customer ID
- Full name
- Email
- Monthly charges
- Contract type
- Churn status
- Creation timestamp

Inserted eight sample customer records and performed SQL queries to calculate customer churn rates.

## Security and Access Management

Created a dedicated PostgreSQL role named `churn_reader` with read-only access to the customer table.

Verified that SELECT operations were permitted while UPDATE and INSERT operations were denied.

Configured RDS network access through a restricted security group.

## Performance Analysis

Practised:

- B-tree index creation.
- Composite indexes.
- `EXPLAIN ANALYZE`.
- Sequential scan and index scan interpretation.
- PostgreSQL database activity statistics.
- Buffer cache hit ratio analysis.
- Index usage statistics.
- Connection monitoring using `pg_stat_activity`.

## Backup and Recovery

Created a manual RDS database snapshot and restored it to a separate RDS instance.

Verified the restored database, customer records, indexes, and read-only access permissions.

## Monitoring and Alerting

Configured Amazon CloudWatch to monitor:

- CPU utilization.
- Database connections.
- Freeable memory.
- Free storage space.

Created a CloudWatch alarm named `postgres-lab-low-storage` with an SNS email notification for low available storage.

## Key Learning Outcomes

This project provided practical exposure to:

- Cloud-hosted PostgreSQL administration.
- AWS RDS configuration and connectivity.
- Database security and access management.
- SQL performance investigation.
- Database backup and recovery.
- CloudWatch monitoring and operational alerting.

## Disclaimer

This is a learning project using sample customer data. It is not a production deployment. AWS resources and configurations were created for educational purposes.
