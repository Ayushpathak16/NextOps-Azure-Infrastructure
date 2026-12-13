
output "alert_ids" {
  value = {
    for name, alert in azurerm_monitor_metric_alert.this :
    name => alert.id
  }
}

output "alert_names" {
  value = {
    for name, alert in azurerm_monitor_metric_alert.this :
    name => alert.name
  }
}
