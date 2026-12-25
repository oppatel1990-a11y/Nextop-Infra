variable "subnet" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "resource_group_ids" {
  type = map(string)
}

variable "virtual_network_ids" {
  type = map(string)
}