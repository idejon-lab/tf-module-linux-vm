resource "azurerm_resource_group" "example" {
  name     = "rg-${var.name}"
  location = var.location
}
locals {
  context = {
    resource_group_name = azurerm_resource_group.example.name
    location            = azurerm_resource_group.example.location
    tags                = { environment = "dev", managed_by = "terraform", repo = "tf-module-linux-vm" }
  }
}
variable "admin" { type = object({ username = string, ssh_public_key = string }) }
variable "image" { type = object({ publisher = string, offer = string, sku = string, version = string }) }
variable "size" { type = string }
resource "azurerm_virtual_network" "example" {
  name                = "vnet-${var.name}"
  resource_group_name = azurerm_resource_group.example.name
  location            = var.location
  address_space       = ["10.240.0.0/16"]
}
resource "azurerm_subnet" "example" {
  name                            = "snet-test"
  resource_group_name             = azurerm_resource_group.example.name
  virtual_network_name            = azurerm_virtual_network.example.name
  address_prefixes                = ["10.240.1.0/24"]
  default_outbound_access_enabled = false
}
module "example" {
  source       = "../"
  name         = var.name
  context      = local.context
  network      = { subnet_id = azurerm_subnet.example.id, private_ip = "10.240.1.4" }
  admin        = var.admin
  image        = var.image
  size         = var.size
  os_disk_type = "StandardSSD_LRS"
  # This example creates no identity. Existing UAMIs can be supplied explicitly.
  system_assigned_identity_enabled = false
  identity_ids                     = var.identity_ids
}
