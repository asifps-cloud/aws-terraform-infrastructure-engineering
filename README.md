AWS Network Foundation Using Terraform

Day 01 | Cloud Infrastructure & Terraform Engineering Bootcamp
AWS
Terraform
Linux
Status

📌 Project Overview
This project demonstrates the provisioning and management of foundational AWS networking infrastructure using Terraform.
The objective is to build a secure network foundation for a hypothetical enterprise engineering application migrating from an on-premises data center to AWS.
The project focuses on:
AWS VPC and subnet provisioning
Network segmentation
Security Group configuration
Terraform resource dependencies
Terraform state management
Infrastructure drift detection
Infrastructure validation and change management
All infrastructure resources are provisioned and managed using Terraform.

🛠️ Technologies Used
Technology
Purpose
Amazon Web Services
Cloud infrastructure
Terraform 1.16.1
Infrastructure as Code
AWS Provider 6.x
AWS resource management
AWS CLI
AWS authentication and verification
Linux
Terraform execution environment
Git & GitHub
Version control and documentation
AWS Region: `ap-south-1` (Mumbai)

🏗️ Infrastructure Architecture
The infrastructure consists of one VPC containing two private subnets.
Network Configuration
Resource
Configuration
VPC
10.0.0.0/16
Application Subnet
10.0.1.0/24
Database Subnet
10.0.2.0/24
Availability Zone
ap-south-1a
Application Security Group
engineering-app-sg
Database Security Group
engineering-db-sg

Architecture Design
The application and database tiers are separated into different subnets.
Both subnets use private networking without direct internet connectivity.
The VPC's local route enables communication between the subnet CIDRs, subject to network security controls.
No Internet Gateway or NAT Gateway was provisioned.

Planned Enterprise Application
The infrastructure is designed to support:
EC2 application servers
Amazon RDS MySQL database
Corporate users accessing the application over HTTPS
Private connectivity between AWS and on-premises infrastructure
Note: EC2, RDS, and hybrid connectivity are not deployed in this project.
This lab focuses exclusively on networking and security infrastructure.

🔐 Network Security Configuration
Two Security Groups were implemented.
Application Security Group
Name: `engineering-app-sg`
Inbound rule:
Protocol
Port
Source
TCP
443
192.168.10.0/24
Outbound rule:
Protocol
Port
Destination
TCP
3306
Database Security Group

Database Security Group
Name: `engineering-db-sg`
Inbound rule:
Protocol
Port
Source
TCP
3306
Application Security Group

Security Design Decisions
Application access is restricted to a designated corporate network CIDR.
Database access is restricted to resources associated with the Application Security Group.
Security Group references are used instead of individual EC2 IP addresses.
Application outbound traffic is restricted to the required MySQL port.
No public internet connectivity is configured.

Why Use Security Group References?
Referencing the Application Security Group allows additional application instances to access the database without modifying database ingress rules.
This simplifies infrastructure scaling and Security Group management.
Actual connectivity also requires appropriate routing, security controls, and database authentication.

📁 Project Structure
```text
01-network-foundations/
│
├── versions.tf
├── provider.tf
├── main.tf
├── security.tf
├── README.md
├── .gitignore
└── .terraform.lock.hcl
```

File Descriptions
File
Description
versions.tf
Terraform and AWS provider requirements
provider.tf
AWS provider configuration
main.tf
VPC and subnet resources
security.tf
Security Groups and network rules
README.md
Project documentation
.gitignore
Excludes state and sensitive files
.terraform.lock.hcl
Provider dependency lock file

🚀 Deployment Steps

Prerequisites
Terraform CLI installed
AWS CLI installed
AWS credentials configured
Appropriate AWS permissions
Linux environment

Step 1: Initialize Terraform
```bash
terraform init
```
Initializes the Terraform working directory and installs required providers.

Step 2: Format Terraform Configuration
```bash
terraform fmt
```
Formats Terraform configuration files.

Step 3: Validate Configuration
```bash
terraform validate
```
Validates Terraform configuration syntax and internal consistency.

Step 4: Review Infrastructure Plan
```bash
terraform plan
```
Displays proposed infrastructure changes before deployment.

Step 5: Deploy Infrastructure
```bash
terraform apply
```
Creates the infrastructure after reviewing and approving the plan.

✅ Deployment Results
Infrastructure was provisioned in two stages.
Stage 1: Network Provisioning
Resources:
1 VPC
2 private subnets
Terraform plan:
```text
Plan: 3 to add, 0 to change, 0 to destroy.
```
Deployment completed successfully.
Stage 2: Security Configuration
Resources:
2 Security Groups
2 ingress rules
1 egress rule
Terraform plan:
```text
Plan: 5 to add, 0 to change, 0 to destroy.
```
Deployment completed successfully.
Total Resources
8 Terraform-managed AWS resources were successfully provisioned.

🔗 Terraform Resource Dependencies
Terraform automatically determines resource creation order using a dependency graph.
Example:
```hcl
vpc_id = aws_vpc.main.id
```
This creates an implicit dependency between the subnet and VPC.
Terraform ensures the VPC exists before creating the subnet.
Similarly:
```hcl
referenced_security_group_id = aws_security_group.app_sg.id
```
Creates a dependency on the Application Security Group.
Key Learning
Terraform does not provision resources according to their position within `.tf` files.
Instead, Terraform evaluates dependencies and can create independent resources concurrently.

📊 Terraform State Management
Terraform maintains state to track managed infrastructure resources.
The following command was used:
```bash
terraform state list
```
This displayed the eight managed resources.
Individual resources can be inspected using:
```bash
terraform state show aws_vpc.main
```
ormation about the relationship between Terraform resource addresses and actual AWS resources.
State is important for:
Infrastructure tracking
Change management
Resource lifecycle management
Drift detection
Terraform state files must be protected and should not be committed to public repositories.

🔍 Infrastructure Drift Detection
A controlled drift detection exercise was performed to understand how Terraform identifies manual infrastructure changes.
Initial Configuration
The Application Security Group allowed:
```text
Protocol: TCP
Port: 443
Source: 192.168.10.0/24
```
Manual Modification
The Security Group rule was manually changed through the AWS Console.
Updated source:
```text
192.168.20.0/24
```
However, the Terraform configuration still specified:
```hcl
cidr_ipv4 = "192.168.10.0/24"
```
Drift Detection
The following command was executed:
```bash
terraform plan
```
Terraform successfully detected the difference between the deployed infrastructure and the Terraform configuration.

Observations
Terraform detected the manually introduced change.
The deployed Security Group rule differed from the desired configuration.
Terraform proposed corrective infrastructure changes.

Key Learnings
Terraform can detect infrastructure drift.
Manual AWS changes can cause differences between actual and desired infrastructure.
Terraform plans must be reviewed before applying corrections.
Approved infrastructure changes should be reflected in Terraform configuration.
Production infrastructure changes require impact assessment and appropriate approvals.

🛡️ Security Best Practices
The following practices were incorporated:
Private subnet architecture
Restricted Security Group ingress
Controlled application egress
Security Group references
No hardcoded AWS credentials
Terraform-managed infrastructure
Infrastructure plan review before deployment

Production Considerations
A production implementation should additionally evaluate:
Multi-AZ deployment
Private hybrid connectivity
IAM least privilege
Encryption
Centralized monitoring and logging
Remote Terraform state
State locking
Backup and disaster recovery
Infrastructure CI/CD
Change approval workflows

🧪 Validation Commands
Command
Purpose
terraform init
Initialize Terraform
terraform fmt
Format configuration
terraform validate
Validate configuration
terraform plan
Review proposed changes
terraform apply
Deploy infrastructure
terraform state list
List managed resources
terraform state show
Inspect resource state

🧹 Resource Cleanup
Before removing the infrastructure, review the destruction plan:
```bash
terraform plan -destroy
```
After verifying the resources to be removed:
```bash
terraform destroy
```
This removes the Terraform-managed lab infrastructure.
Cleanup status: Completed successfully using Terraform destroy. All eight Terraform-managed resources were removed.

📚 Key Learnings
Through this project, I gained practical experience in:
Provisioning AWS VPCs using Terraform.
Creating private subnets.
Implementing Security Groups.
Configuring application-to-database network access.
Understanding Terraform dependency graphs.
Inspecting Terraform state.
Detecting infrastructure drift.
Reviewing infrastructure changes before applying them.

Engineering Takeaway
Infrastructure as Code is not only about automating resource provisioning.
It also enables repeatable infrastructure deployments, configuration consistency, version-controlled changes, and systematic infrastructure management.

🔮 Future Enhancements
Planned improvements include:
Multi-AZ VPC architecture
Public and private subnet routing
Internet Gateway and NAT Gateway
EC2 application deployment
Application Load Balancer
Amazon RDS
VPC endpoints
Reusable Terraform modules
Remote state management
Terraform CI/CD pipelines
These capabilities will be implemented in subsequent projects.

👨‍💻 Author
Asif PS
AWS Certified Solutions Architect – Associate
Areas of Focus:
AWS Cloud Infrastructure
Terraform
Cloud Networking
Cloud Security
Infrastructure Automation
Enterprise Application Migration
⭐ This project is part of my AWS Infrastructure, Terraform & Cloud Security Engineering Bootcamp, focused on developing practical cloud engineering skills through hands-on infrastructure projects.
