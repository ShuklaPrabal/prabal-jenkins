terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "prabal_rg"
    storage_account_name = "prabalstorage"
    container_name       = "terraform-state-prabal"
    key                  = "jenkins-demo.tfstate"
  }
}

provider "azurerm" {
  features {}

}

resource "azurerm_resource_group" "prabal_rg" {
  name     = "prabal-JenkinsTerraformRG"
  location = "Central US"
}

resource "azurerm_virtual_network" "prabal_vnet" {
  name                = "prabal-JenkinsVNet"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.prabal_rg.location
  resource_group_name = azurerm_resource_group.prabal_rg.name
}
