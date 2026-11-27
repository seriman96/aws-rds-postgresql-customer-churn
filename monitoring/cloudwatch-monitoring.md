# CloudWatch Monitoring

## Overview
Amazon CloudWatch was used to monitor the AWS RDS PostgreSQL instance.

## Metrics Monitored
The project used CloudWatch to review key RDS metrics, including:

- CPU utilization
- Database connections
- Freeable memory
- Free storage space

## Alarm Configuration
Created a CloudWatch alarm named:

`postgres-lab-low-storage`

The alarm was configured to monitor the database's available storage.

## Monitoring Queries
PostgreSQL system views were also used to inspect database activity and performance.

See:
- `sql/monitoring_queries.sql`
- `sql/performance_analysis.sql`

## Learning Outcomes
- Practiced monitoring RDS metrics through CloudWatch.
- Created a CloudWatch alarm for storage monitoring.
- Explored PostgreSQL statistics for database activity and performance.
