# 🚀 NextOps – Enterprise Azure Infrastructure with Terraform

An enterprise-style Azure Infrastructure as Code (IaC) project built using **Terraform**, designed to provision scalable, secure, and highly available cloud infrastructure for the NextOps application.

The project follows a modular Terraform architecture with reusable modules for networking, compute, security, database, and monitoring services.

## 🏗️ Architecture Overview

The project is designed around a modular Azure cloud architecture.

### Core Components

**Networking**
- Hub-and-Spoke Virtual Network Architecture
- VNet Peering
- Network Security Groups (NSGs)
- Route Tables
- Dedicated Application and Database Subnets
- Private DNS Zones

**Compute & Application Delivery**
- Azure Application Gateway with WAF v2
- Linux Virtual Machine Scale Sets (VMSS)
- VMSS Autoscaling
- Nginx Web Server

**Database**
- Azure Database for PostgreSQL – Flexible Server
- Private Network Connectivity
- Private DNS Integration
- Automated Backup Configuration

**Security**
- Azure Key Vault
- Private Endpoints
- Azure Bastion
- SSH Authentication

**Monitoring & Observability**
- Azure Monitor
- Log Analytics Workspace
- Diagnostic Settings
- Metric Alerts
- CPU and Application Gateway Health Monitoring

## 🧰 Technology Stack

| Category | Technology |
|---|---|
| Cloud Platform | Microsoft Azure |
| Infrastructure as Code | Terraform |
| CLI | Azure CLI |
| Version Control | Git & GitHub |
| Compute | Azure VM Scale Sets |
| Networking | Azure VNet, NSG, VNet Peering |
| Load Balancing | Application Gateway WAF v2 |
| Database | PostgreSQL Flexible Server |
| Security | Key Vault, Azure Bastion |
| Monitoring | Azure Monitor, Log Analytics |
| Operating System | Ubuntu Linux |
| Web Server | Nginx |

## 📂 Repository Structure

```text
NextOps-Azure-Infrastructure/
│
├── modules/
│   ├── resource-group/
│   ├── networking/
│   ├── vnet-peering/
│   ├── nsg/
│   ├── route-table/
│   ├── application-gateway/
│   ├── vmss/
│   ├── autoscale/
│   ├── postgresql/
│   ├── private-dns/
│   ├── key-vault/
│   ├── bastion/
│   ├── log-analytics/
│   ├── monitoring/
│   └── alerts/
│
├── environments/
│   ├── dev/
│   └── prod/
│
├── scripts/
│   ├── install-nginx.sh
│   ├── deploy-nextops.sh
│   └── health-check.sh
│
├── .gitignore
└── README.md
```

Each Terraform module contains:

- `main.tf` – Azure resource definitions.
- `variables.tf` – Input variables.
- `outputs.tf` – Module outputs.

## ⚙️ Prerequisites

- Microsoft Azure Subscription
- Terraform CLI
- Azure CLI
- Git
- Visual Studio Code
- SSH Key Pair

## 🚀 Deployment Guide

### 1. Clone Repository

```bash
git clone https://github.com/Ayushpathak16/NextOps-Azure-Infrastructure.git

cd NextOps-Azure-Infrastructure
```

### 2. Login to Azure

```bash
az login
```

Select your subscription:

```bash
az account set --subscription "<SUBSCRIPTION_ID>"
```

### 3. Configure Environment

```bash
cd environments/dev
```

Configure environment-specific values in your local `terraform.tfvars` file.

### 4. Initialize Terraform

```bash
terraform init
```

### 5. Validate Configuration

```bash
terraform fmt -recursive
terraform validate
```

### 6. Review Infrastructure Plan

```bash
terraform plan -out=dev.tfplan
```

### 7. Deploy Infrastructure

```bash
terraform apply dev.tfplan
```

### 8. View Outputs

```bash
terraform output
```

## 🔐 Remote State Management

The project uses Azure Storage Account for remote Terraform state management.

Key benefits:

- Centralized state storage
- State locking
- Safer infrastructure collaboration
- Persistent infrastructure state

## 💡 Key Learning Areas

- Modular Terraform development
- Azure Infrastructure as Code
- Hub-and-Spoke networking
- Private networking and DNS
- Application Gateway and WAF configuration
- VM Scale Sets and autoscaling
- Azure PostgreSQL Flexible Server
- Key Vault and private endpoints
- Azure Monitor and Log Analytics
- Terraform state management
- Infrastructure lifecycle management

## 🔮 Future Enhancements

- GitHub Actions for Terraform CI/CD
- Automated Terraform validation and planning
- Infrastructure security and compliance checks
- Production environment configuration
- Application deployment automation

## ⚠️ Cost Management

Some Azure services may incur ongoing charges. Review resource usage and costs regularly.

When infrastructure is no longer required, review the Terraform destroy plan before deleting resources.

```bash
terraform destroy
```

## 👨‍💻 Author

**Ayush Pathak**

Cloud & DevOps Engineering | Microsoft Azure | Terraform | Infrastructure as Code

GitHub: https://github.com/Ayushpathak16

---

⭐ If you find this project useful, feel free to explore the repository and share feedback.
