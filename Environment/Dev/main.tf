module "azurerm_resource_group" {
  source         = "../../Module/Azure_Resource_Group"
  resource_group = var.resource_group
}

module "azurerm_virtual_network" {
  source             = "../../Module/Azure_Virtual_Network"
  virtual_network    = var.virtual_network
  resource_group_ids = module.azurerm_resource_group.resource_group_ids
}

module "azurerm_subnet" {
  source              = "../../Module/Azure_Subnet"
  subnet              = var.subnet
  resource_group_ids  = module.azurerm_resource_group.resource_group_ids
  virtual_network_ids = module.azurerm_virtual_network.virtual_network_ids
}

module "azurerm_network_security_group" {
  source                 = "../../Module/network_security_group"
  network_security_group = var.network_security_group
  resource_group_ids     = module.azurerm_resource_group.resource_group_ids
}

module "azurerm_public_ip" {
  source             = "../../Module/public_ip"
  pip                = var.public_ip
  resource_group_ids = module.azurerm_resource_group.resource_group_ids
}

module "azurerm_network_interface" {
  source                     = "../../Module/azurerm_network_interface_card"
  network_interface          = var.network_interface
  subnet_ids                 = module.azurerm_subnet.subnet_ids
  public_ip_ids              = module.azurerm_public_ip.public_ip_ids
  network_security_group_ids = module.azurerm_network_security_group.network_security_group_ids
}

module "azurerm_virtual_machine" {
  source                = "../../Module/Virtual_Machine"
  vm                    = var.vm
  resource_group_ids    = module.azurerm_resource_group.resource_group_ids
  network_interface_ids = module.azurerm_network_interface.network_interface_ids
}