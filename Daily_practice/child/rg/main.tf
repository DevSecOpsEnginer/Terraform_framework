terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.8.0"
    }
  }
  #   backend "azurerm" {
  #     resource_group_name  = "rg1"
  #     storage_account_name = "storagerg12334"
  #     container_name       = "tfstate"
  #     key                  = "terraform.tfstate"
  #   }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}




resource "azurerm_resource_group" "rg" {
  for_each = var.rg_name
  name     = each.key
  location = each.value
  #   managed_by = "shruti"
}

