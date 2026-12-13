
variable "peerings" {
  description = "Map of bidirectional VNet peering connections"

  type = map(object({
    resource_group_name          = string
    source_vnet_name             = string
    remote_virtual_network_id    = string
    allow_virtual_network_access = optional(bool, true)
    allow_forwarded_traffic      = optional(bool, false)
    allow_gateway_transit        = optional(bool, false)
    use_remote_gateways          = optional(bool, false)
  }))
}
