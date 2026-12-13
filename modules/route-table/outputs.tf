
output "route_table_ids" {
  value = {
    for name, rt in azurerm_route_table.this :
    name => rt.id
  }
}

output "route_table_names" {
  value = {
    for name, rt in azurerm_route_table.this :
    name => rt.name
  }
}
