terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # Remote state backend placeholder - update with real Azure Storage details before running terraform init
  backend "azurerm" {
    resource_group_name  = "rg-saurav"
    storage_account_name = "sauravstorage123485"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
