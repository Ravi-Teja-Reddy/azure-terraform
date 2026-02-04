terraform {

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

module "rg" {

    source   = "../../modules/resource-group"
    name     = "rg-dev"
    location = "East US" 

}