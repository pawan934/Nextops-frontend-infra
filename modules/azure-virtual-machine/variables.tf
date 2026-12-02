variable "virtual_machine" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    location             = string
    size                 = string
    admin_username       = string
    admin_password       = string
    nic_name             = string
    config_name          = string
    subnet_name          = string
    virtual_network_name = string
    pip_name             = string
  }))
}
