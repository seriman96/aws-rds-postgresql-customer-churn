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

The alarm monitors the RDS `FreeStorageSpace` metric.

Configuration:
- Threshold: 2,000,000,000 bytes (2 GB).
- Evaluation period: 5 minutes.
- Datapoints to alarm: 1.

## SNS Notifications and Alerting

Configured Amazon Simple Notification Service (SNS) to support CloudWatch alarm notifications.

- Created an SNS topic named `postgres-lab-alerts`.
- Configured an email subscription to the topic.
- Confirmed the email subscription.
- Linked the `postgres-lab-low-storage` CloudWatch alarm to the SNS topic.
- Verified the SNS topic reference in the CloudWatch alarm configuration.

This configuration provides an email notification pathway when the low-storage alarm enters its configured alarm state.

## Monitoring Queries
PostgreSQL system views were also used to inspect database activity and performance.

See:
- `sql/monitoring_queries.sql`
- `sql/performance_analysis.sql`

## Learning Outcomes
- Practiced monitoring RDS metrics through CloudWatch.
- Created a CloudWatch alarm for storage monitoring.
- Configured SNS email notifications.
- Explored PostgreSQL statistics for database activity and performance.
