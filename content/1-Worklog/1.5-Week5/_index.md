---
title: "Week 5 Worklog"
date: 2026-11-07
weight: 5
chapter: false
pre: " <b> 1.5. </b> "
---

### Week 5 Objectives:

* Complete theoretical knowledge regarding storage services on AWS via Module 04 lecture videos.
* Carry out hands-on labs on the web system following the curriculum: Lab 14, Lab 24, and Lab 25.

### Tasks to be carried out this week:
| Day | Task Content | Start Date | Completion Date | Reference Material |
| :--- | :--- | :---: | :---: | :--- |
| **2** | **Topic: Overview of AWS Storage Services & Module 04 Theory**<br>• *Knowledge:* Amazon S3 object storage characteristics, storage tiering mechanisms (Storage Classes), data lifecycle management (Lifecycle), S3 Versioning, Static Website hosting, and CORS configuration. Overview of Snow Family offline physical appliances, AWS Storage Gateway gateway types, Disaster Recovery concepts (RTO/RPO), and centralized backup management service AWS Backup.<br>• *Action:* Watch lecture video series, take technical notes, and prepare account environment. | 11/02/2026 | 11/02/2026 | [Module 04-01](https://www.youtube.com/watch?v=hsCfP0IxoaM), [Module 04-02](https://www.youtube.com/watch?v=_yunukwcAwc), [Module 04-03](https://www.youtube.com/watch?v=mPBjB6Ltl_Q), [Module 04-04](https://www.youtube.com/watch?v=YXn8Q_Hpsu4) |
| **3** | **Topic: Virtual Machine Migration with AWS VM Import/Export (Lab 14)**<br>• *Knowledge:* Principles of converting local virtual machine disks (.vmdk/.vhd) into AMIs on AWS and vice versa via AWS CLI. Configuring IAM role `vmimport` and S3 bucket access permissions.<br>• *Practice:* Create an Ubuntu virtual machine on VMware Workstation, export the vmdk file, upload to S3 bucket, configure IAM role and policies via CLI, run `import-image` command to create an AMI, launch an EC2 instance from the AMI for verification, test exporting back to S3, and clean up resources. | 11/03/2026 | 11/03/2026 | [VM Import/Export](https://000014.awsfcaj.com/) |
| **4** | **Topic: Hybrid Cloud Storage with AWS Storage Gateway (Lab 24)**<br>• *Knowledge:* File Gateway architecture, mapping mechanism between network file shares (SMB/NFS) and S3 objects, the role of local cache storage (Cache Storage).<br>• *Practice:* Create an S3 bucket, deploy an EC2 instance from the Storage Gateway AMI with an additional 150 GB EBS volume as cache storage, activate File Gateway, create an SMB File Share connected to S3, mount the logical network drive on Windows using `net use`, verify bidirectional file synchronization, and clean up the environment. | 11/04/2026 | 11/04/2026 | [Deploy File Storage Gateway](https://000024.awsfcaj.com/) |
| **5** | **Topic: Deploying Amazon FSx for Windows File Server & Performance Benchmarking (Lab 25 - Part 1)**<br>• *Knowledge:* FSx for Windows File Server architecture, Multi-AZ deployment models across SSD and HDD storage types, integration with Microsoft Active Directory for centralized management.<br>• *Practice:* Deploy infrastructure via CloudFormation, provision Multi-AZ SSD and HDD FSx file systems, connect via RDP to the Windows server to manage file shares using `fsmgmt.msc`, configure share folder permissions, execute real-world read/write performance benchmarking scripts using DiskSpd and fio on PowerShell. | 11/05/2026 | 11/05/2026 | [Amazon FSx for Windows File Server](https://000025.awsfcaj.com/) |
| **6** | **Topic: Advanced Feature Administration & Optimization for Amazon FSx (Lab 25 - Part 2)**<br>• *Knowledge:* Data Deduplication mechanism, Shadow Copies backup mechanism, User Storage Quotas, and Continuously Available (CA) file shares for Microsoft SQL Server.<br>• *Practice:* Connect remote PowerShell session to FSx to enable and schedule Data Deduplication, activate Shadow Copies, configure user storage quotas, set up CA Share, test scaling storage capacity and throughput capacity, and clean up all deployed infrastructure. | 11/06/2026 | 11/06/2026 | [Amazon FSx for Windows File Server](https://000025.awsfcaj.com/) |


### Week 5 Achievements:
#### Monday (11/02/2026)
* Completed watching the 4-video lecture series on the AWS Study Group YouTube channel covering core storage services in Module 04.
* Summarized core characteristics of Amazon S3 regarding the object storage model, unlimited overall storage capacity, maximum size of 5 TB per individual object, and various storage classes.
* Noted S3 access authorization mechanisms via ACLs and Bucket Policies, as well as the operation of Versioning and CORS configuration for static websites.
* Researched Snow Family physical hardware appliances specialized for large-scale offline data migration.
* Differentiated use cases for the three storage gateway types in AWS Storage Gateway: File Gateway, Volume Gateway, and Tape Gateway.
* Recorded Disaster Recovery concepts with two key metrics RTO and RPO, and centralized backup management capabilities of AWS Backup.

#### Tuesday (11/03/2026)
* Installed an Ubuntu Desktop virtual machine on VMware Workstation on a personal computer and successfully exported the virtual disk in `.vmdk` format.
* Created an S3 bucket on AWS and uploaded the virtual disk file `Ubuntu-disk1.vmdk` to prepare input data.
* Used AWS CLI to create an IAM role named `vmimport`, and attached trust relationship policy and permissions to access the corresponding S3 bucket.
* Ran `aws ec2 import-image` command from CLI and monitored the process to successfully create a new AMI from the vmdk file.
* Launched an EC2 instance from the newly created AMI, configured security groups, and successfully connected via SSH to the operating system using MobaXterm.
* Conducted test commands to export the virtual machine from EC2 instance and AMI back into vmdk format stored on S3 via AWS CLI prior to cleaning up resources.

#### Wednesday (11/04/2026)
* Created an S3 bucket in Singapore region as the target data storage location for the Storage Gateway hands-on lab.
* Launched an EC2 instance from the AMI provided by Storage Gateway service with instance type `m5.large` and attached an additional 150 GB EBS volume as cache storage.
* Completed File Gateway activation steps on the management console and configured the Cache Storage partition.
* Created an SMB File Share directly connected to the newly created S3 bucket and configured guest access credentials.
* Used `net use` command in Command Prompt on Windows to mount the network shared folder as a local logical drive.
* Tested creating a new file inside the mounted drive and verified that the file was automatically synchronized to the S3 bucket before performing environment cleanup.

#### Thursday (11/05/2026)
* Used CloudFormation template to automatically provision the hands-on environment consisting of VPC, Active Directory, and a Windows management server.
* Configured and created two Multi-AZ Amazon FSx for Windows File Server file systems on both SSD and HDD storage.
* Connected via RDP to the Windows server and utilized the Shared Folders GUI utility (`fsmgmt.msc`) to create new file shares.
* Configured granular access permissions for shared folders based on Active Directory users and groups.
* Ran benchmark test scripts to measure file system read and write performance using DiskSpd and fio tools on PowerShell.
* Monitored resource utilization and file system throughput metrics on the Amazon CloudWatch console.

#### Friday (11/06/2026)
* Connected remote PowerShell session to the FSx system to enable Data Deduplication and configure automated data scanning schedules.
* Enabled Shadow Copies feature and verified restoring files to previous versions.
* Configured User Storage Quotas to limit the maximum storage capacity allocated to individual users.
* Successfully configured Continuously Available (CA) file shares to meet storage requirements for Microsoft SQL Server databases.
* Tested scaling Storage Capacity and Throughput Capacity on the AWS Management Console.
* Monitored the complete scaling process and successfully deleted the CloudFormation stack along with FSx systems following proper cleanup procedures.
