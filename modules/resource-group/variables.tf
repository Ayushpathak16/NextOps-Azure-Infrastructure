
variable "resource_groups" {
  description = "Map of Azure Resource Groups"

  type = map(object({
    location = string
    purpose  = string
    tags     = optional(map(string), {})
  }))
}

variable "common_tags" {
  description = "Common tags applied to all Resource Groups"

  type = map(string)
}
