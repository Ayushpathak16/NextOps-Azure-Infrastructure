
output "vnet_ids" {
  description = "Map of Virtual Network IDs"

  value = {
    for key, vnet in azurerm_virtual_network.this :
    key => vnet.id
  }
}

output "vnet_names" {
  description = "Map of Virtual Network names"

  value = {
    for key, vnet in azurerm_virtual_network.this :
    key => vnet.name
  }
}

output "subnet_ids" {
  description = "Map of Subnet IDs"

  value = {
    for key, subnet in azurerm_subnet.this :
    key => subnet.id
  }
}

output "subnet_names" {
  description = "Map of Subnet names"

  value = {
    for key, subnet in azurerm_subnet.this :
    key => subnet.name
  }
}
