variable "resource_group" {
  type = map(object({
    name     = string
    location = string
  }))
}
variable "virtual_network" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
variable "subnet" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}
variable "network_interface" {
  type = map(object({
    name                        = string
    location                    = string
    resource_group_name         = string
    subnet_name                 = string
    public_ip_name              = string
    network_security_group_name = string
  }))
}
variable "network_security_group" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}
variable "public_ip" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
  }))
}
variable "vm" {
  type = map(object({
    name                   = string
    location               = string
    resource_group_name    = string
    network_interface_name = string
    vm_size                = string
    admin_username         = string
    admin_password         = string
  }))
}