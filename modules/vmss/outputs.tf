
output "vmss_id" {
  value = azurerm_linux_virtual_machine_scale_set.this.id
}

output "vmss_name" {
  value = azurerm_linux_virtual_machine_scale_set.this.name
}

output "vmss_identity_principal_id" {
  value = azurerm_linux_virtual_machine_scale_set.this.identity[0].principal_id
}

output "vmss_instances" {
  value = azurerm_linux_virtual_machine_scale_set.this.instances
}
