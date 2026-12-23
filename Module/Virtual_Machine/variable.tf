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

variable "resource_group_ids" {
  type = map(string)
}

variable "network_interface_ids" {
  type = map(string)
}