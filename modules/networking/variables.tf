
variable "virtual_networks" {
  description = "Map of Virtual Networks and their subnets"

  type = map(object({
    resource_group_name = string
    location            = string
    address_space       = list(string)

    subnets = map(object({
      address_prefixes  = list(string)
      service_endpoints = optional(list(string), [])

      delegation = optional(object({
        name         = string
        service_name = string
        actions      = list(string)
      }))
    }))
  }))
}

variable "common_tags" {
  description = "Common tags for networking resources"
  type        = map(string)
}
