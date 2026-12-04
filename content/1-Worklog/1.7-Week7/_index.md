---
title: "Week 7 Worklog"
date: 2026-11-21
weight: 7
chapter: false
pre: " <b> 1.7. </b> "
---


### Week 7 Objectives:

* Complete theoretical content on AWS database services through the Module 06 video series (RDS, Aurora, Redshift, ElastiCache).
* Deploy the hands-on lab for creating, connecting, and operating databases with Amazon RDS (Lab 05).
* Perform the lab on schema conversion and data migration using AWS SCT and AWS DMS (Lab 43).
* Test the auto-scaling capability of AWS DMS Serverless and practice monitoring and troubleshooting data migration tasks.

### Tasks to be carried out this week:
| Day | Task | Start Date | Completion Date | Reference Material |
| ------ | ------ | ------ | ------ | ------ |
| **2** | **Topic: Overview of AWS Database Services & Module 06 Theory** <br>• *Knowledge:* Distinguish between relational (RDBMS) and non-relational (NoSQL) databases, OLTP transactional and OLAP analytical models, Indexing and Transaction Log mechanisms; Amazon RDS service architecture (Multi-AZ, Read Replica); Amazon Aurora cluster storage architecture; Amazon Redshift data warehouse solution (MPP architecture, Redshift Spectrum, Columnar storage) and Amazon ElastiCache caching service (Redis, Memcached).<br>• *Execution:* Watch the lecture video series on YouTube and take technical notes. | 11/16/2026 | 11/16/2026 | [Module 06-01](https://www.youtube.com/watch?v=OOD2RwWuLRw), [Module 06-02](https://www.youtube.com/watch?v=qbrobQZrokY), [Module 06-03](https://www.youtube.com/watch?v=UvdiRW34aNI) |
| **3** | **Topic: Deploying and Managing Amazon RDS (Lab 05)** <br>• *Knowledge:* Network architecture for databases (VPC, DB Subnet Group across 2 AZs, Security Group); automated backup mechanisms and manual Snapshot creation on RDS.<br>• *Practice:* Create VPC, Security Group, and DB Subnet Group; launch a MySQL DB instance; create an EC2 instance as the application server; install MySQL client, create database, tables, and insert data; deploy a Node.js application running in the background with PM2 connected to RDS; test snapshot creation and data restoration; clean up resources. | 11/17/2026 | 11/17/2026 | [Amazon Relational Database Service (Amazon RDS)](https://000005.awsfcaj.com/) |
| **4** | **Topic: Schema Conversion with AWS SCT & Configuring AWS DMS (Lab 43 - Part 1)** <br>• *Knowledge:* Process of converting table structures, foreign keys, and stored procedures from source databases (SQL Server/Oracle) to target databases (Aurora MySQL/PostgreSQL); roles of Replication Instance and Endpoints in AWS DMS.<br>• *Practice:* Provision infrastructure using CloudFormation; connect to EC2 via Fleet Manager and install AWS Schema Conversion Tool (SCT); connect to the source database, analyze compatibility reports, and convert schema to Aurora; modify incompatible stored procedure code; create DMS Replication Instance, Source Endpoint, and Target Endpoint. | 11/18/2026 | 11/18/2026 | [AWS Workshop - Data Migration](https://000043.awsfcaj.com/) |
| **5** | **Topic: Executing Data Migration Tasks & Testing DMS Serverless (Lab 43 - Part 2)** <br>• *Knowledge:* Full Load data migration mechanism combined with Change Data Capture (CDC); automatic scaling up and down of DMS Capacity Units (DCU) in AWS DMS Serverless based on actual traffic.<br>• *Practice:* Create and run a DMS Migration Task; verify migrated data on the target database; configure Serverless Replication; run a script to generate random data on the source database to simulate increased load; observe DCU scale-up and scale-down events on CloudWatch charts. | 11/19/2026 | 11/19/2026 | [AWS Workshop - Data Migration](https://000043.awsfcaj.com/) |
| **6** | **Topic: Monitoring, Troubleshooting DMS & Environment Cleanup (Lab 43 - Part 3)** <br>• *Knowledge:* Metrics for monitoring data migration progress (CloudWatch Metrics, Task Logs, Table Statistics); causes and solutions for Memory Pressure and Table Errors.<br>• *Practice:* Check migrated row statistics via Table Statistics; view task logs on CloudWatch; practice troubleshooting steps; clean up all resources in order: delete DMS Task, Endpoints, Replication Instance, S3 Bucket, and CloudFormation Stack. | 11/20/2026 | 11/20/2026 | [AWS Workshop - Data Migration](https://000043.awsfcaj.com/) |


### Week 7 Achievements:
* Completed Module 06 theory: database models on AWS, operational architecture of Amazon RDS, Amazon Aurora, Amazon Redshift, and Amazon ElastiCache.
* Set up database networking including VPC, DB Subnet Group distributed across multiple Availability Zones, and Security Group rules allowing EC2 access to the database port.
* Successfully launched a MySQL database on RDS, connected from EC2 via CLI, and deployed a Node.js web application connected to the database.
* Created manual Snapshots and verified the database restoration process from a snapshot on RDS.
* Installed and used AWS SCT to analyze compatibility, automatically convert table structures from the source database to Aurora, and fix stored procedure syntax.
* Configured AWS DMS with Replication Instance, Source Endpoint, Target Endpoint, and executed data migration tasks combined with Change Data Capture (CDC).
* Configured and tested the auto-scaling DCU feature of AWS DMS Serverless under transactional load generated on the source database.
* Used CloudWatch Logs and Table Statistics to verify data integrity and diagnose issues during the migration process.
* Completed cleanup of all experimental resources on the AWS account in the proper sequence to avoid unexpected charges.
