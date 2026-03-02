 Production-Grade AWS Infrastructure using Terraform (DevOps Stack)

This repository contains Terraform code to provision a **production-ready AWS infrastructure** following **Infrastructure as Code (IaC)** and **DevOps best practices**.

The setup provisions networking, security, CI/CD tooling, monitoring, and scalable application infrastructure in an automated and repeatable manner.

---

## 🚀 Architecture Overview

**Provisioned components:**
- Custom **VPC** with public and private subnets
- **Internet Gateway** and **NAT Gateway** for controlled internet access
- Public and private **Route Tables**
- **Network ACLs** and **Security Groups** (layered security)
- **Jenkins** for CI/CD automation
- **SonarQube** for static code analysis
- **Grafana** for monitoring & observability
- **Ansible** control node for configuration management
- **Application Load Balancer (ALB)**
- **Auto Scaling Group (ASG)** using Launch Templates
- **Amazon ECR** for Docker image storage
- **S3 bucket with versioning** for Terraform remote state
- SSH key pair for secure access

---

## 🧱 Infrastructure Components

### Networking
- Custom VPC with CIDR-based IP planning
- Two public subnets across multiple Availability Zones
- One private subnet with outbound access via NAT Gateway
- Route table associations for public and private traffic separation

### Security
- Fine-grained **Security Groups** for:
  - Jenkins
  - SonarQube
  - Grafana
  - HTTP traffic
  - Load Balancer
- **Network ACLs** to control inbound/outbound traffic at subnet level
- Principle of least privilege applied wherever possible

### Compute & Scaling
- EC2 instances for:
  - Jenkins (with automated installation via user-data)
  - SonarQube
  - Grafana
  - Ansible
- Launch Template for application instances
- Auto Scaling Group for high availability and scalability
- Application Load Balancer for traffic distribution

### CI/CD & Observability
- Jenkins installed automatically via shell script
- SonarQube for code quality checks
- Grafana for monitoring visualization
- ECR repository for container image storage

---

## 🔧 Tools & Technologies Used

- **Terraform**
- **AWS (EC2, VPC, ALB, ASG, S3, ECR, IAM)**
- **Jenkins**
- **SonarQube**
- **Grafana**
- **Ansible**
- **Linux**
- **Shell scripting**

---

## 📁 Repository Structure


.
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── backend.tf
├── installation-files/
│ ├── jenkins_install.sh
│ ├── Ansible.sh
│ ├── Garfana.sh
├── README.md
├── .gitignore


---

## 🔐 Terraform State Management

- Terraform state is **NOT committed** to GitHub
- Remote backend configured using:
  - **S3 bucket** (with versioning enabled)
  - Optional DynamoDB locking (recommended for teams)
- This ensures state security and safe concurrent operations

---

## ▶️ How to Deploy

### Prerequisites
- AWS account
- IAM user with required permissions
- Terraform installed
- AWS credentials configured securely

### Steps
```bash
terraform init
terraform plan
terraform apply
🧠 What I Learned

Designing secure and scalable AWS infrastructure using Terraform

Infrastructure as Code principles and idempotent deployments

VPC networking, NAT gateways, and routing strategies

CI/CD tooling setup on cloud infrastructure

Auto Scaling and Load Balancing for high availability

Terraform state management and best practices

Real-world DevOps workflows and system design

📌 Notes

Sensitive files such as .tfstate, .terraform/, and secrets are excluded from version control

This project focuses on hands-on DevOps and cloud engineering practices

👨‍💻 Author

Abdul Wahed Mutayyib
Fresher DevOps Engineer
Hands-on with Terraform, AWS, CI/CD, Docker, and Cloud Infrastructure
