resource "azurerm_network_security_group" "nsg" {
  for_each            = var.network_security_group
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  security_rule {
    name                       = "http"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

output "network_security_group_ids" {
  value = { for key, nsg in azurerm_network_security_group.nsg : key => nsg.id }
}