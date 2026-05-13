terraform {
  required_providers {
    azurerm={
        source = "hashicorp/azurerm"
        version = "4.72.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "dhurandar"
    storage_account_name = "dhurandar"
    container_name = "dhurandar"
    key = "babitaji.tfstate"
    
  }
}

provider "azurerm" {
  features {}
}