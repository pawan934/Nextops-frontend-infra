subscription_id = "258033c2-b3d8-48b3-8feb-ac43441804a0"

resource_groups = {
  rg1 = {
    name     = "rg-nextops-dev-ci"
    location = "Central India"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "vnet-nextops-dev-ci"
    location            = "Central India"
    resource_group_name = "rg-nextops-dev-ci"
    address_space       = "10.0.0.0/16"
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-nextops-dev-ci"
    virtual_network_name = "vnet-nextops-dev-ci"
    address_prefixes     = "10.0.1.0/24"
  }
}

public_ips = {
  pip1 = {
    name                = "pip-nextops-dev-01"
    resource_group_name = "rg-nextops-dev-ci"
    location            = "Central India"
  }
}

virtual_machines = {
  vm1 = {
    name                 = "vm-nextops-dev-01"
    resource_group_name  = "rg-nextops-dev-ci"
    location             = "Central India"
    size                 = "Standard_B1s"
    admin_username       = "azureuser"
    admin_password       = "Nextops@Dev1234!"
    nic_name             = "nic-nextops-dev-01"
    config_name          = "ipconfig1"
    subnet_name          = "frontend-subnet"
    virtual_network_name = "vnet-nextops-dev-ci"
    pip_name             = "pip-nextops-dev-01"
  }
}
