terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # State store created by 01-labsetup/initialize.ps1; access uses Entra ID, not storage keys.
  backend "azurerm" {
    resource_group_name  = "rg-migscreencia-tf"
    storage_account_name = "stmigstfstate20261123"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
