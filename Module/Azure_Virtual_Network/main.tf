resource "azurerm_virtual_network" "vnet" {
  for_each            = var.virtual_network
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
}

output "virtual_network_ids" {
  value = { for key, vnet in azurerm_virtual_network.vnet : key => vnet.id }
}