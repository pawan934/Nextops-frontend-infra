variable "subnet" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    address_prefixes     = string
    virtual_network_name = string
  }))
}
