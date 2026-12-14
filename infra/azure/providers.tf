terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.14"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
  backend "azurerm" {
    resource_group_name  = "mediguess-tfstate-rg"
    storage_account_name = "mediguesstfstate2026"
    container_name       = "tfstate"
    key                  = "mediguess.tfstate"
  }
}

# Authentification : `az login` avant `terraform apply`.
provider "azurerm" {
  features {}
  subscription_id                 = var.subscription_id
  resource_provider_registrations = "none"
}
