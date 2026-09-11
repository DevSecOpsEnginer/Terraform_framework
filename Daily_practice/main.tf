terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}

# resource "azurerm_resource_group" "rg2" {
#   name     = "rg2"
#   location = "east us"

# }

resource "azurerm_resource_group" "rg6" {
  name     = "rg4"
  location = "centralindia"
}

