
output "application_gateway_id" {
  value = azurerm_application_gateway.this.id
}

output "application_gateway_name" {
  value = azurerm_application_gateway.this.name
}

output "public_ip_address" {
  value = azurerm_public_ip.this.ip_address
}

output "backend_address_pool_id" {
  value = one(
    azurerm_application_gateway.this.backend_address_pool[*].id
  )
}

output "waf_policy_id" {
  value = azurerm_web_application_firewall_policy.this.id
}
