
# Create Network Security Groups

resource "azurerm_network_security_group" "this" {
  for_each = var.network_security_groups

  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  tags = var.common_tags
}

# Create NSG Security Rules dynamically

resource "azurerm_network_security_rule" "this" {
  for_each = {
    for rule in flatten([
      for nsg_name, nsg in var.network_security_groups : [
        for rule_name, rule in nsg.rules : {
          key                         = "${nsg_name}/${rule_name}"
          nsg_name                    = nsg_name
          rule_name                   = rule_name
          priority                    = rule.priority
          direction                   = rule.direction
          access                      = rule.access
          protocol                    = rule.protocol
          source_port_range           = rule.source_port_range
          destination_port_range      = rule.destination_port_range
          source_address_prefix       = rule.source_address_prefix
          destination_address_prefix  = rule.destination_address_prefix
          resource_group_name         = nsg.resource_group_name
        }
      ]
    ]) : rule.key => rule
  }

  name                        = each.value.rule_name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix

  resource_group_name         = each.value.resource_group_name
  network_security_group_name = azurerm_network_security_group.this[each.value.nsg_name].name
}
resource "azurerm_subnet_network_security_group_association" "this" {
  for_each = var.subnet_associations

  subnet_id = each.value.subnet_id

  network_security_group_id = azurerm_network_security_group.this[
    each.value.nsg_name
  ].id
}