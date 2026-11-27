# AWS RDS PostgreSQL – Backup and Recovery

## Overview

This document describes the backup and recovery exercises performed using Amazon RDS PostgreSQL.

## Manual Snapshot

Created a manual RDS snapshot before performing recovery testing.

**Snapshot identifier:**
`postgres-lab-before-recovery-20261126`

## Snapshot Restoration

Restored the manual snapshot into a separate RDS instance:

`postgres-lab-restore-test`

## Recovery Verification

Connected to the restored PostgreSQL instance and verified:

- Database availability.
- Database name and PostgreSQL version.
- Customer records in the `customers` table.
- Total customer count.
- Churn rate.
- Existing database indexes.
- PostgreSQL user roles and access privileges.

Also tested the dedicated `churn_reader` account to confirm that SELECT operations were permitted while UPDATE operations were denied.

## Cleanup

After successful verification, the temporary restored RDS instance was deleted to avoid unnecessary AWS costs.

## Key Learning Outcomes

- Creating manual RDS snapshots.
- Restoring PostgreSQL databases from snapshots.
- Verifying database recovery.
- Validating database objects and permissions after restoration.
- Managing temporary AWS resources to control costs.
