
variable "resource_group_name" {
  type = string
}

variable "alerts" {
  description = "Map of Azure Monitor metric alerts"

  type = map(object({
    description       = string
    scope_resource_id = string
    metric_namespace  = string
    metric_name       = string
    aggregation       = string
    operator          = string
    threshold         = number
    severity          = number
    frequency         = optional(string, "PT1M")
    window_size       = optional(string, "PT5M")
  }))
}
