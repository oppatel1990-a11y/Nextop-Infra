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

variable "subnet_ids" {
  type = map(string)
}

variable "public_ip_ids" {
  type = map(string)
}

variable "network_security_group_ids" {
  type = map(string)
}