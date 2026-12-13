
output "resource_group_ids" {
  description = "NEXTops resource group IDs"
  value       = module.resource_groups.resource_group_ids
}

output "virtual_network_ids" {
  description = "NEXTops virtual network IDs"
  value       = module.networking.vnet_ids
}

output "application_gateway_public_ip" {
  description = "Application Gateway public IP"
  value       = module.application_gateway.public_ip_address
}

output "application_gateway_id" {
  description = "Application Gateway resource ID"
  value       = module.application_gateway.application_gateway_id
}

output "vmss_id" {
  description = "Virtual Machine Scale Set ID"
  value       = module.vmss.vmss_id
}

output "vmss_name" {
  description = "Virtual Machine Scale Set name"
  value       = module.vmss.vmss_name
}

output "postgresql_server_fqdn" {
  description = "Private PostgreSQL server FQDN"
  value       = module.postgresql.postgresql_fqdn
}

output "postgresql_database_name" {
  description = "PostgreSQL database name"
  value       = module.postgresql.database_name
}

output "key_vault_uri" {
  description = "Key Vault URI"
  value       = module.key_vault.key_vault_uri
}

output "bastion_public_ip" {
  description = "Azure Bastion public IP"
  value       = module.bastion.bastion_public_ip
}

output "log_analytics_workspace_id" {
  description = "Log Analytics workspace ID"
  value       = module.log_analytics.workspace_id
}

output "autoscale_setting_id" {
  description = "VMSS autoscale setting ID"
  value       = module.autoscale.autoscale_setting_id
}
