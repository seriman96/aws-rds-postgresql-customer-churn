# Lessons Learned – AWS RDS PostgreSQL Customer Churn Project

## 1. Project Overview

This project provided hands-on experience deploying, configuring, monitoring, and administering a PostgreSQL database hosted on Amazon Relational Database Service (Amazon RDS).

Using a customer churn database, I practised PostgreSQL administration and explored AWS services for database security, performance monitoring, backup, and recovery.

## 2. Key Technical Lessons

### Amazon RDS and Database Connectivity

- Learned how to deploy and connect to a PostgreSQL database hosted on Amazon RDS.
- Practised connecting remotely using the PostgreSQL command-line tool (`psql`).
- Investigated connectivity problems involving DNS resolution, public accessibility, security groups, and network access.
- Learned the importance of configuring authorized client IP addresses and PostgreSQL port 5432.

### PostgreSQL Database Administration

- Created database tables and managed customer records.
- Worked with primary keys, unique constraints, data types, and default values.
- Created and managed PostgreSQL indexes.
- Used SQL queries to analyse customer churn and calculate churn percentages.

### Database Security and Access Control

- Created a dedicated PostgreSQL role named `churn_reader`.
- Configured read-only access to the `customers` table.
- Verified that SELECT operations were permitted.
- Tested UPDATE and DELETE operations and confirmed that unauthorized modifications were rejected.

This exercise demonstrated the importance of applying least-privilege access control.

### Query Performance and Optimization

- Created B-tree indexes and a composite index.
- Used `EXPLAIN ANALYZE` to investigate query execution plans.
- Compared sequential scans and index usage.
- Explored PostgreSQL statistics through system views.
- Investigated database activity, index usage, and buffer cache hit ratios.

An important observation was that PostgreSQL selected sequential scans for some queries because the sample database contained only eight customer records.

This demonstrated that index creation does not automatically guarantee index usage; query plans depend on factors such as table size and the query planner's cost estimates.

### Backup and Recovery

- Created a manual Amazon RDS snapshot.
- Restored the snapshot to a separate RDS instance.
- Connected to the restored database and verified its customer records, indexes, and access permissions.
- Deleted the temporary restored instance after completing the recovery exercise.

This provided practical exposure to database backup and recovery procedures.

### Monitoring and Alerting

- Explored Amazon CloudWatch metrics for the RDS instance.
- Reviewed CPU utilization, database connections, freeable memory, and free storage space.
- Created a CloudWatch alarm named `postgres-lab-low-storage`.
- Created an Amazon SNS topic named `postgres-lab-alerts`.
- Confirmed the email subscription and verified the SNS topic reference in the CloudWatch alarm configuration.

This demonstrated how AWS monitoring and notification services can support database operations.

## 3. Challenges Encountered

### Remote Database Connectivity

One of the main challenges was establishing a reliable connection to the RDS instance.

I investigated DNS resolution, public accessibility, security group rules, and client IP address changes.

Using PowerShell commands such as `nslookup` and `Test-NetConnection` helped identify connectivity issues and verify TCP access to port 5432.

### Understanding Query Execution Plans

I initially expected PostgreSQL to use the indexes created for the customer table.

However, execution plans showed sequential scans for several queries.

This helped me understand that database indexing must be evaluated using actual execution plans and realistic workloads.

### Backup and Recovery Validation

Restoring an RDS snapshot to a separate instance provided an opportunity to verify that database records, indexes, and permissions were preserved.

It also reinforced the importance of testing recovery procedures rather than assuming that a successful snapshot alone guarantees recoverability.

## 4. Key Takeaways

Through this project, I strengthened my understanding of:

- PostgreSQL database administration.
- Amazon RDS deployment and connectivity.
- AWS networking and security groups.
- Database roles and access permissions.
- SQL performance analysis and indexing.
- PostgreSQL monitoring statistics.
- Amazon RDS snapshots and recovery.
- Amazon CloudWatch monitoring.
- Amazon SNS email notification configuration.

## 5. Future Improvements

Potential improvements for a future version of this project include:

- Testing with a larger and more realistic customer dataset.
- Comparing query performance before and after indexing.
- Exploring automated backup retention and point-in-time recovery.
- Investigating PostgreSQL connection pooling.
- Exploring infrastructure automation using Terraform.
- Developing more advanced database monitoring and alerting.

## 6. Conclusion

This project provided practical experience working with PostgreSQL in an AWS cloud environment.

It strengthened my understanding of database administration, cloud connectivity, access control, performance investigation, backup and recovery, and operational monitoring.

The project represents a practical foundation for continuing to develop my skills in cloud database administration and AWS infrastructure. 
