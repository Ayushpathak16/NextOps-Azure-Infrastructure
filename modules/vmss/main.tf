
resource "azurerm_linux_virtual_machine_scale_set" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  sku       = var.vm_size
  instances = var.instance_count

  admin_username                  = var.admin_username
  disable_password_authentication = true

  upgrade_mode = "Manual"
  overprovision = false

  custom_data = var.custom_data

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_ssh_public_key
  }

  network_interface {
    name    = "nic-${var.name}"
    primary = true

    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = var.subnet_id

      application_gateway_backend_address_pool_ids = [
        var.application_gateway_backend_pool_id
      ]
    }
  }

  identity {
    type = "SystemAssigned"
  }

  tags = var.common_tags
}
