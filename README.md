# Terraform-Based AWS 3-Tier Architecture

This project implements a complete **AWS 3-Tier Architecture** using **Terraform (Infrastructure as Code)**.  
All resources are provisioned automatically with a focus on proper networking, security isolation, and real-world cloud design.

---

## Architecture Overview

The infrastructure follows a standard **3-tier design**:

- **Web Tier (Public)** – Handles client requests
- **Application Tier (Private)** – Handles backend processing
- **Database Tier (Private)** – Stores application data

All components are deployed inside a **custom VPC** with controlled traffic flow enforced using **Security Groups**.

---

## AWS Services Used

- AWS VPC
- Public & Private Subnets
- Internet Gateway
- Route Tables
- EC2
- RDS (MySQL)
- Security Groups
- Terraform

---

## Infrastructure Design

- **Region:** us-east-1  
- **VPC CIDR:** 10.0.0.0/16  

### Subnets

| Layer | Subnet Type | CIDR | Availability Zone |
|--------|-------------|------|-------------------|
| Web    | Public      | 10.0.1.0/24 | us-east-1a |
| App    | Private     | 10.0.2.0/24 | us-east-1a |
| DB     | Private     | 10.0.3.0/24 | us-east-1b |

---

## Security Group Design

- **Web Security Group**
  - Allows HTTP (80) from the internet
  - Allows SSH (22) from user public IP

- **App Security Group**
  - Allows application traffic only from Web EC2 on port 5000

- **DB Security Group**
  - Allows MySQL (3306) only from App EC2

This enforces strict **Web → App → Database** traffic flow.

---

## Network Access

- Internet access is provided only to the **Web EC2** using an **Internet Gateway**
- The **App EC2 and RDS** remain isolated in private subnets
- **NAT Gateway is not used** in this project

---

## Terraform Code Structure

### provider.tf
- Defines the AWS provider
- Sets the deployment region to **us-east-1**

---

### vpc.tf
- Creates a **custom VPC (10.0.0.0/16)**
- Creates:
  - 1 Public Subnet
  - 2 Private Subnets
- Attaches an **Internet Gateway**
- Configures route tables and subnet associations

---

### security-groups.tf
- Creates three security groups:
  - Web SG
  - App SG
  - DB SG
- Controls allowed ports between each tier

---

### ec2.tf
- Deploys:
  - Web EC2 in the public subnet
  - App EC2 in the private subnet
- Configures:
  - SSH key pair
  - Public IP only for Web EC2
  - Correct security group attachment

---

### rds.tf
- Creates a **MySQL RDS instance**
- Uses a **DB Subnet Group across 2 AZs**
- Keeps the database **private**
- Attaches the DB security group

---

### variables.tf (if used)
- Stores reusable values such as:
  - Region
  - CIDR blocks
  - Instance types
  - Database credentials

---

### outputs.tf (if used)
- Displays:
  - Web EC2 Public IP
  - RDS Endpoint

---

## Deployment Using Terraform

### Initialize
```bash
terraform init
Plan
bash
Copy code
terraform plan
Apply
bash
Copy code
terraform apply
Destroy
bash
Copy code
terraform destroy
Key Highlights
Fully automated infrastructure using Terraform

Custom VPC with public and private subnets

Web server exposed to the internet

Backend and database fully isolated

Multi-AZ database subnet configuration

Strict security group chaining

Project Use Case
This project demonstrates:

AWS Networking fundamentals

Secure 3-tier cloud architecture

Infrastructure as Code using Terraform

Real DevOps-style provisioning workflow

Author
Kartik
DevOps Learner | AWS | Terraform | Linux | CI/CD

Future Enhancements
Add NAT Gateway for outbound access in private subnets

Add Application Load Balancer

Add Auto Scaling Groups

Add CloudWatch Monitoring

Add CI/CD pipeline for application deployment
