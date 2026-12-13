
variable "route_tables" {
  description = "Map of Azure Route Tables"

  type = map(object({
    resource_group_name = string
    location            = string

    routes = optional(map(object({
      address_prefix         = string
      next_hop_type          = string
      next_hop_in_ip_address = optional(string)
    })), {})
  }))
}

variable "common_tags" {
  description = "Common tags"
  type        = map(string)
}

variable "subnet_associations" {
  description = "Subnet to Route Table associations"

  type = map(object({
    subnet_id      = string
    route_table_name = string
  }))

  default = {}
}