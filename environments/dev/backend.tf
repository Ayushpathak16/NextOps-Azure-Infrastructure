
terraform {
  backend "azurerm" {
    resource_group_name  = "nextops-backend"
    storage_account_name = "nextopsbackendst"
    container_name       = "tfstate"
    key                  = "nextops/dev.tfstate"

    use_azuread_auth = true
  }
}
