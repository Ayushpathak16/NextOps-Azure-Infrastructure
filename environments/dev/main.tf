
locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = var.common_tags
}

data "azurerm_client_config" "current" {}

# Resource Groups
module "resource_groups" {
  source = "../../modules/resource-group"

  resource_groups = var.resource_groups
  common_tags     = local.common_tags
}

# Networking
module "networking" {
  source = "../../modules/networking"

  virtual_networks = {
    for name, vnet in var.virtual_networks :
    name => merge(vnet, {
      resource_group_name = module.resource_groups.resource_group_names[vnet.resource_group_name]
    })
  }

  common_tags = local.common_tags

  depends_on = [module.resource_groups]
}

# VNet Peering
module "vnet_peering" {
  source = "../../modules/vnet-peering"

  peerings = {
    hub-to-app = {
      resource_group_name       = "rg-nextops-network-dev"
      source_vnet_name          = "vnet-nextops-hub-dev"
      remote_virtual_network_id = module.networking.vnet_ids["vnet-nextops-app-dev"]
    }

    app-to-hub = {
      resource_group_name       = "rg-nextops-network-dev"
      source_vnet_name          = "vnet-nextops-app-dev"
      remote_virtual_network_id = module.networking.vnet_ids["vnet-nextops-hub-dev"]
    }

    hub-to-data = {
      resource_group_name       = "rg-nextops-network-dev"
      source_vnet_name          = "vnet-nextops-hub-dev"
      remote_virtual_network_id = module.networking.vnet_ids["vnet-nextops-data-dev"]
    }

    data-to-hub = {
      resource_group_name       = "rg-nextops-network-dev"
      source_vnet_name          = "vnet-nextops-data-dev"
      remote_virtual_network_id = module.networking.vnet_ids["vnet-nextops-hub-dev"]
    }
  }

  depends_on = [module.networking]
}

# Network Security Groups
module "nsg" {
  source = "../../modules/nsg"

  network_security_groups = {
    nsg-nextops-appgateway-dev = {
      resource_group_name = "rg-nextops-network-dev"
      location            = var.location

      rules = {
        allow-http = {
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "80"
          source_address_prefix      = "Internet"
          destination_address_prefix = "*"
        }

        allow-https = {
          priority                   = 110
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "443"
          source_address_prefix      = "Internet"
          destination_address_prefix = "*"
        }

        allow-gateway-manager = {
          priority                   = 120
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "65200-65535"
          source_address_prefix      = "GatewayManager"
          destination_address_prefix = "*"
        }

        allow-azure-load-balancer = {
          priority                   = 130
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "*"
          source_port_range          = "*"
          destination_port_range     = "*"
          source_address_prefix      = "AzureLoadBalancer"
          destination_address_prefix = "*"
        }
      }
    }

    nsg-nextops-vmss-dev = {
      resource_group_name = "rg-nextops-network-dev"
      location            = var.location

      rules = {
        allow-appgateway-to-vmss = {
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "80"
          source_address_prefix      = "10.1.1.0/24"
          destination_address_prefix = "10.1.2.0/24"
        }
      }
    }

    nsg-nextops-postgres-dev = {
      resource_group_name = "rg-nextops-network-dev"
      location            = var.location

      rules = {
        allow-vmss-to-postgres = {
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "5432"
          source_address_prefix      = "10.1.2.0/24"
          destination_address_prefix = "10.2.1.0/24"
        }
      }
    }
  }

  subnet_associations = {
    appgateway = {
      subnet_id = module.networking.subnet_ids["vnet-nextops-app-dev/snet-appgateway"]
      nsg_name  = "nsg-nextops-appgateway-dev"
    }

    vmss = {
      subnet_id = module.networking.subnet_ids["vnet-nextops-app-dev/snet-vmss"]
      nsg_name  = "nsg-nextops-vmss-dev"
    }
  }

  common_tags = local.common_tags

  depends_on = [module.resource_groups]
}

# Route Tables
module "route_table" {
  source = "../../modules/route-table"

  route_tables = {
    rt-nextops-app-dev = {
      resource_group_name = "rg-nextops-network-dev"
      location            = var.location
      routes              = {}
    }

    rt-nextops-data-dev = {
      resource_group_name = "rg-nextops-network-dev"
      location            = var.location
      routes              = {}
    }
  }

  subnet_associations = {
    vmss = {
      subnet_id        = module.networking.subnet_ids["vnet-nextops-app-dev/snet-vmss"]
      route_table_name = "rt-nextops-app-dev"
    }

    postgres = {
      subnet_id        = module.networking.subnet_ids["vnet-nextops-data-dev/snet-postgres"]
      route_table_name = "rt-nextops-data-dev"
    }
  }

  common_tags = local.common_tags

  depends_on = [module.resource_groups]
}

# Application Gateway WAF v2
module "application_gateway" {
  source = "../../modules/application-gateway"

  name                = "agw-nextops-dev"
  resource_group_name = "rg-nextops-network-dev"
  location            = var.location

  subnet_id = module.networking.subnet_ids["vnet-nextops-app-dev/snet-appgateway"]

  backend_pool_name = "nextops-backend-pool"

  min_capacity = 1
  max_capacity = 2

  common_tags = local.common_tags

  depends_on = [
    module.networking,
    module.nsg
  ]
}

# Linux Virtual Machine Scale Set
module "vmss" {
  source = "../../modules/vmss"

  name                = "vmss-nextops-app-dev"
  resource_group_name = "rg-nextops-compute-dev"
  location            = var.location

  subnet_id = module.networking.subnet_ids["vnet-nextops-app-dev/snet-vmss"]

  application_gateway_backend_pool_id = module.application_gateway.backend_address_pool_id

  instance_count = var.vmss_instance_count
  vm_size        = var.vmss_sku

  admin_username       = var.vm_admin_username
  admin_ssh_public_key = var.vm_admin_ssh_public_key

  custom_data = base64encode(
    file("${path.root}/../../scripts/install-nginx.sh")
  )

  common_tags = local.common_tags

  depends_on = [
    module.application_gateway,
    module.nsg,
    module.route_table
  ]
}

# PostgreSQL Private DNS
module "private_dns" {
  source = "../../modules/private-dns"

  zone_name           = "nextops-dev.postgres.database.azure.com"
  resource_group_name = "rg-nextops-data-dev"

  virtual_network_ids = {
    app  = module.networking.vnet_ids["vnet-nextops-app-dev"]
    data = module.networking.vnet_ids["vnet-nextops-data-dev"]
  }

  depends_on = [module.networking]
}

# PostgreSQL Flexible Server
module "postgresql" {
  source = "../../modules/postgresql"

  name                = var.postgres_server_name
  resource_group_name = "rg-nextops-data-dev"
  location            = var.location

  delegated_subnet_id = module.networking.subnet_ids["vnet-nextops-data-dev/snet-postgres"]

  private_dns_zone_id = module.private_dns.private_dns_zone_id

  administrator_login    = var.postgres_admin_username
  administrator_password = var.postgres_admin_password

  database_name    = var.postgres_database_name
  postgres_version = "16"
  sku_name         = var.postgres_sku_name
  storage_mb       = 32768

  common_tags = local.common_tags

  depends_on = [
    module.private_dns,
    module.networking
  ]
}

# Key Vault Private DNS
module "private_dns_keyvault" {
  source = "../../modules/private-dns"

  zone_name           = "privatelink.vaultcore.azure.net"
  resource_group_name = "rg-nextops-security-dev"

  virtual_network_ids = {
    app  = module.networking.vnet_ids["vnet-nextops-app-dev"]
    data = module.networking.vnet_ids["vnet-nextops-data-dev"]
  }

  depends_on = [module.networking]
}

# Key Vault
module "key_vault" {
  source = "../../modules/key-vault"

  name                = var.key_vault_name
  resource_group_name = "rg-nextops-security-dev"
  location            = var.location

  tenant_id = data.azurerm_client_config.current.tenant_id

  subnet_id = module.networking.subnet_ids["vnet-nextops-data-dev/snet-private-endpoints"]

  private_dns_zone_id = module.private_dns_keyvault.private_dns_zone_id

  common_tags = local.common_tags

  depends_on = [
    module.private_dns_keyvault,
    module.networking
  ]
}

# Azure Bastion
module "bastion" {
  source = "../../modules/bastion"

  name                = "bas-nextops-dev"
  resource_group_name = "rg-nextops-security-dev"
  location            = var.location

  subnet_id = module.networking.subnet_ids["vnet-nextops-hub-dev/AzureBastionSubnet"]

  common_tags = local.common_tags

  depends_on = [module.networking]
}

# Log Analytics Workspace
module "log_analytics" {
  source = "../../modules/log-analytics"

  name                = "law-nextops-dev"
  resource_group_name = "rg-nextops-monitor-dev"
  location            = var.location

  retention_in_days = 30
  common_tags       = local.common_tags

  depends_on = [module.resource_groups]
}

# Application Gateway Monitoring
module "monitoring" {
  source = "../../modules/monitoring"

  name = "diag-nextops-appgateway-dev"

  target_resource_id         = module.application_gateway.application_gateway_id
  log_analytics_workspace_id = module.log_analytics.workspace_id

  log_categories = [
    "ApplicationGatewayAccessLog",
    "ApplicationGatewayFirewallLog"
  ]

  metric_categories = ["AllMetrics"]

  depends_on = [
    module.application_gateway,
    module.log_analytics
  ]
}

# Azure Monitor Metric Alerts
module "alerts" {
  source = "../../modules/alerts"

  resource_group_name = "rg-nextops-monitor-dev"

  alerts = {
    vmss-high-cpu = {
      description       = "Alert when VMSS average CPU exceeds 80 percent"
      scope_resource_id = module.vmss.vmss_id
      metric_namespace  = "Microsoft.Compute/virtualMachineScaleSets"
      metric_name       = "Percentage CPU"
      aggregation       = "Average"
      operator          = "GreaterThan"
      threshold         = 80
      severity          = 2
    }

    appgateway-unhealthy-hosts = {
      description       = "Alert when Application Gateway has unhealthy backend hosts"
      scope_resource_id = module.application_gateway.application_gateway_id
      metric_namespace  = "Microsoft.Network/applicationGateways"
      metric_name       = "UnhealthyHostCount"
      aggregation       = "Average"
      operator          = "GreaterThan"
      threshold         = 0
      severity          = 1
    }

    postgres-high-cpu = {
      description       = "Alert when PostgreSQL CPU exceeds 80 percent"
      scope_resource_id = module.postgresql.postgresql_server_id
      metric_namespace  = "Microsoft.DBforPostgreSQL/flexibleServers"
      metric_name       = "cpu_percent"
      aggregation       = "Average"
      operator          = "GreaterThan"
      threshold         = 80
      severity          = 2
    }
  }

  depends_on = [
    module.vmss,
    module.application_gateway,
    module.postgresql
  ]
}

# VMSS Autoscaling
module "autoscale" {
  source = "../../modules/autoscale"

  name                = "autoscale-nextops-vmss-dev"
  resource_group_name = "rg-nextops-monitor-dev"
  location            = var.location

  target_resource_id = module.vmss.vmss_id

  common_tags = local.common_tags

  depends_on = [
    module.vmss,
    module.log_analytics
  ]
}
