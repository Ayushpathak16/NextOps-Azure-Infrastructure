
# Create Virtual Networks

resource "azurerm_virtual_network" "this" {
  for_each = var.virtual_networks

  name                = each.key
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  address_space       = each.value.address_space

  tags = var.common_tags
}

# Create Subnets dynamically

resource "azurerm_subnet" "this" {
  for_each = {
    for subnet in flatten([
      for vnet_key, vnet in var.virtual_networks : [
        for subnet_key, subnet in vnet.subnets : {
          key                 = "${vnet_key}/${subnet_key}"
          vnet_key            = vnet_key
          subnet_key          = subnet_key
          resource_group_name = vnet.resource_group_name
          address_prefixes    = subnet.address_prefixes
          delegation          = subnet.delegation
        }
      ]
    ]) : subnet.key => subnet
  }

  name                 = each.value.subnet_key
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = azurerm_virtual_network.this[each.value.vnet_key].name

  address_prefixes = each.value.address_prefixes

  dynamic "delegation" {
    for_each = each.value.delegation == null ? [] : [each.value.delegation]

    content {
      name = delegation.value.name

      service_delegation {
        name    = delegation.value.service_name
        actions = delegation.value.actions
      }
    }
  }
}
