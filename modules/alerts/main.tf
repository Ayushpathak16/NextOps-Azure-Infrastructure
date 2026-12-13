
resource "azurerm_monitor_metric_alert" "this" {
  for_each = var.alerts

  name                = each.key
  resource_group_name = var.resource_group_name
  description         = each.value.description

  scopes = [
    each.value.scope_resource_id
  ]

  severity      = each.value.severity
  enabled       = true
  frequency     = each.value.frequency
  window_size   = each.value.window_size
  auto_mitigate = true

  criteria {
    metric_namespace = each.value.metric_namespace
    metric_name      = each.value.metric_name
    aggregation      = each.value.aggregation
    operator         = each.value.operator
    threshold        = each.value.threshold
  }
}
