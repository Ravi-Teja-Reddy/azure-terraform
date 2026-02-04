terraform {

    backend "azurerm" {

        resource_group_name = "rg-tfstate"
        storage_account_name = "tfravistate12345"
        container_name       = "tfstate"
        key                  = "azure-terraform-lab.tfstate"
    }

    required_providers {

      azurerm = {

        source = "hashicorp/azurerm"
        version = "~> 3.0"

      }
    }
}


provider "azurerm" {

    features {}
}


resource "azurerm_resource_group" "rg" {

    name = var.resource_group_name
    location = var.location
}