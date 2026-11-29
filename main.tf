resource "azurerm_network_interface" "this" {
  name                  = "nic-${var.name}"
  resource_group_name   = var.context.resource_group_name
  location              = var.context.location
  ip_forwarding_enabled = var.network.ip_forwarding
  ip_configuration {
    name                          = "primary"
    subnet_id                     = var.network.subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.network.private_ip
    public_ip_address_id          = var.network.public_ip_id
  }
  tags = var.context.tags
}
resource "azurerm_linux_virtual_machine" "this" {
  name                            = var.name
  resource_group_name             = var.context.resource_group_name
  location                        = var.context.location
  size                            = var.size
  admin_username                  = var.admin.username
  disable_password_authentication = true
  network_interface_ids           = [azurerm_network_interface.this.id]
  admin_ssh_key {
    username   = var.admin.username
    public_key = var.admin.ssh_public_key
  }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.os_disk_type
  }
  source_image_reference {
    publisher = var.image.publisher
    offer     = var.image.offer
    sku       = var.image.sku
    version   = var.image.version
  }
  lifecycle {
    precondition {
      condition     = var.custom_data == null ? true : length(base64encode(var.custom_data)) <= 87380
      error_message = "Azure VM custom data must fit within 64 KiB; move large payloads to a separately verified artifact."
    }
  }
  custom_data = var.custom_data == null ? null : base64encode(var.custom_data)
  dynamic "identity" {
    for_each = var.system_assigned_identity_enabled || length(var.identity_ids) > 0 ? [1] : []
    content {
      type         = var.system_assigned_identity_enabled ? (length(var.identity_ids) == 0 ? "SystemAssigned" : "SystemAssigned, UserAssigned") : "UserAssigned"
      identity_ids = var.identity_ids
    }
  }
  boot_diagnostics {}
  tags = var.context.tags
}
