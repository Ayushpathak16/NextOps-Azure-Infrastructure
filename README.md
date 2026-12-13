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
├
