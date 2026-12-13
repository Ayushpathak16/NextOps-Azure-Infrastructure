
output "peering_ids" {
  description = "IDs of all VNet peerings"
  value = {
    for name, peering in azurerm_virtual_network_peering.this :
    name => peering.id
  }
}

output "peering_names" {
  description = "Names of all VNet peerings"
  value = {
    for name, peering in azurerm_virtual_network_peering.this :
    name => peering.name
  }
}
