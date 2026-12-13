
output "nsg_ids" {
  description = "Network Security Group IDs"

  value = {
    for name, nsg in azurerm_network_security_group.this :
    name => nsg.id
  }
}

output "nsg_names" {
  description = "Network Security Group names"

  value = {
    for name, nsg in azurerm_network_security_group.this :
    name => nsg.name
  }
}
