resource "azurerm_network_interface" "nic" {
  for_each = var.network_interface

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_name]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_ids[each.value.public_ip_name]
  }
}

resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  for_each                  = var.network_interface
  network_interface_id      = azurerm_network_interface.nic[each.key].id
  network_security_group_id = var.network_security_group_ids[each.value.network_security_group_name]
}

output "network_interface_ids" {
  value = { for key, nic in azurerm_network_interface.nic : key => nic.id }
}