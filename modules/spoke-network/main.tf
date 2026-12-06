variable "location" {
  type = string
}

variable "spoke_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

resource "azurerm_resource_group" "spoke" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "spoke" {
  name                = var.spoke_name
  location            = azurerm_resource_group.spoke.location
  resource_group_name = azurerm_resource_group.spoke.name
  address_space       = var.address_space
}
