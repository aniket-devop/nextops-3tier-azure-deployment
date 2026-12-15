terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-nextops-tfstate-cin"
    storage_account_name = "stnextopstf91342"
    container_name       = "tfstate"
    key                  = "nextops-dev.tfstate"
  }
}

provider "azurerm" {
  features {}
}
