
variable "zone_name" {
  description = "Private DNS zone name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for Private DNS Zone"
  type        = string
}

variable "virtual_network_ids" {
  description = "VNets linked to this private DNS zone"
  type        = map(string)
}
