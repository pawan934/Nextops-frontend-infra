module "resource_group" {
  source = "../../modules/azure-resource-group"

  resource_group = var.resource_groups
}

module "virtual_network" {
  source = "../../modules/azure-virtual-network"

  # Module variable name is spelled 'vrtual_networks' in modules/azure-virtual-network/variables.tf
  vrtual_networks = var.virtual_networks

  depends_on = [module.resource_group]
}

module "subnet" {
  source = "../../modules/azure-subnet"

  subnet = var.subnets

  depends_on = [module.virtual_network]
}

module "public_ip" {
  source = "../../modules/azurerm-publicip"

  pip = var.public_ips

  depends_on = [module.resource_group]
}

module "virtual_machine" {
  source = "../../modules/azure-virtual-machine"

  virtual_machine = var.virtual_machines

  depends_on = [module.subnet, module.public_ip]
}
