variable "subscription_id" {
  description = "Azure subscription ID for the dev environment"
  type        = string
}

variable "resource_groups" {
  description = "Map of Azure resource groups to create"
  type = map(object({
    name     = string
    location = string
  }))
}

variable "virtual_networks" {
  description = "Map of Azure virtual networks to create"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = string
  }))
}

variable "subnets" {
  description = "Map of Azure subnets to create"
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = string
  }))
}

variable "public_ips" {
  description = "Map of Azure public IPs to create"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
  }))
}

variable "virtual_machines" {
  description = "Map of Azure Linux virtual machines to create"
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
