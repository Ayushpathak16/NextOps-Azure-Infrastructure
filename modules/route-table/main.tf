
# Create Route Tables

resource "azurerm_route_table" "this" {
  for_each = var.route_tables

  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  tags = var.common_tags
}

# Create Routes dynamically

resource "azurerm_route" "this" {
  for_each = {
    for route in flatten([
      for rt_name, rt in var.route_tables : [
        for route_name, route in rt.routes : {
          key                    = "${rt_name}/${route_name}"
          route_table_name       = rt_name
          route_name             = route_name
          address_prefix         = route.address_prefix
          next_hop_type          = route.next_hop_type
          next_hop_in_ip_address = route.next_hop_in_ip_address
          resource_group_name    = rt.resource_group_name
        }
      ]
    ]) : route.key => route
  }

  name                   = each.value.route_name
  resource_group_name    = each.value.resource_group_name
  route_table_name       = each.value.route_table_name
  address_prefix         = each.value.address_prefix
  next_hop_type          = each.value.next_hop_type
  next_hop_in_ip_address = each.value.next_hop_in_ip_address

  depends_on = [azurerm_route_table.this]
}
resource "azurerm_subnet_route_table_association" "this" {
  for_each = var.subnet_associations

  subnet_id = each.value.subnet_id

  route_table_id = azurerm_route_table.this[
    each.value.route_table_name
  ].id
}