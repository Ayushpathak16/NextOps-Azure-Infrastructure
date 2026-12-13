
variable "network_security_groups" {
  description = "Map of Network Security Groups"

  type = map(object({
    resource_group_name = string
    location            = string
    rules = map(object({
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = optional(string, "*")
      destination_port_range     = optional(string, "*")
      source_address_prefix      = optional(string, "*")
      destination_address_prefix = optional(string, "*")
    }))
  }))
}

variable "common_tags" {
  description = "Common tags for NSGs"
  type        = map(string)
}
variable "subnet_associations" {
  description = "Subnet to NSG associations"

  type = map(object({
    subnet_id = string
    nsg_name  = string
  }))

  default = {}
}