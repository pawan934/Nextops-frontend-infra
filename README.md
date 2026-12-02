# Nextops-frontend-infra

Modular Terraform configuration for provisioning Azure infrastructure across environments, starting with the `dev` environment.

## Repository Structure

```text
Nextops-frontend-infra/
├── env/
│   └── dev/
│       ├── main.tf            # Module wiring and dependency ordering
│       ├── provider.tf        # Terraform, azurerm provider (~> 4.0), and remote backend
│       ├── variables.tf       # Input variable definitions
│       └── terraform.tfvars   # Dev environment values
└── modules/
    ├── azure-resource-group/  # Azure Resource Group (for_each map)
    ├── azure-virtual-network/ # Azure Virtual Network (for_each map)
    ├── azure-subnet/          # Azure Subnet (for_each map)
    ├── azurerm-publicip/      # Static Azure Public IP (for_each map)
    └── azure-virtual-machine/ # NIC + Ubuntu 22.04 LTS Linux VM (with subnet & PIP data lookups)
```

## Modules

| Module | Resources / Data Sources | Input Variable |
| --- | --- | --- |
| `modules/azure-resource-group` | `azurerm_resource_group` | `resource_group` |
| `modules/azure-virtual-network` | `azurerm_virtual_network` | `vrtual_networks` |
| `modules/azure-subnet` | `azurerm_subnet` | `subnet` |
| `modules/azurerm-publicip` | `azurerm_public_ip` (`Static`) | `pip` |
| `modules/azure-virtual-machine` | `azurerm_network_interface`, `azurerm_linux_virtual_machine`, `data.azurerm_subnet`, `data.azurerm_public_ip` | `virtual_machine` |

## `env/dev` Configuration

- **Terraform**: `>= 1.5.0`
- **Provider**: `hashicorp/azurerm` `~> 4.0`
- **Backend**: Remote `azurerm` state (`env/dev/provider.tf`)
- **Location**: `Central India`
- **Provisioned Resources (via `env/dev/terraform.tfvars`)**:
  - **Resource Group**: `rg-nextops-dev-ci`
  - **Virtual Network**: `vnet-nextops-dev-ci` (`10.0.0.0/16`)
  - **Subnet**: `frontend-subnet` (`10.0.1.0/24`)
  - **Public IP**: `pip-nextops-dev-01` (`Static`)
  - **Linux VM**: `vm-nextops-dev-01` (`Standard_B1s`, Ubuntu 22.04 LTS, NIC `nic-nextops-dev-01`)

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.5.0`
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) authenticated via `az login`
- An existing Azure Storage Account & container matching the `backend "azurerm"` configuration in `env/dev/provider.tf`

## Usage

```powershell
cd env/dev
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

To tear down the dev environment:

```powershell
cd env/dev
terraform destroy
```

> **Note**: `env/dev/terraform.tfvars` contains a lab placeholder `admin_password`. Replace it with a strong password (or switch to SSH keys / Azure Key Vault) outside lab environments.
