
variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "nextops"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "centralindia"
}

variable "common_tags" {
  description = "Common tags for all resources"
  type        = map(string)

  default = {
    project     = "NEXTops"
    environment = "dev"
    managed_by  = "Terraform"
    owner       = "Cloud-DevOps"
  }
}

variable "resource_groups" {
  description = "Resource Groups configuration"

  type = map(object({
    location = string
    purpose  = string
    tags     = optional(map(string), {})
  }))
}

variable "virtual_networks" {
  description = "Virtual Networks configuration"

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

variable "vmss_instance_count" {
  type    = number
  default = 2
}

variable "vmss_sku" {
  type    = string
  default = "Standard_B2s"
}

variable "vm_admin_username" {
  type    = string
  default = "azureuser"
}

variable "vm_admin_ssh_public_key" {
  description = "SSH public key for Linux VMSS"
  type        = string
}

variable "postgres_server_name" {
  description = "Globally unique PostgreSQL server name"
  type        = string
}

variable "postgres_admin_username" {
  type    = string
  default = "nextopsadmin"
}

variable "postgres_admin_password" {
  type      = string
  sensitive = true
}

variable "postgres_database_name" {
  type    = string
  default = "nextops"
}

variable "postgres_sku_name" {
  type    = string
  default = "B_Standard_B1ms"
}

variable "key_vault_name" {
  description = "Globally unique Key Vault name"
  type        = string
}
