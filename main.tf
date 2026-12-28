terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "4116346b-5ded-4f3b-8387-f8d055802adc"
  features {}
}

data "azurerm_resource_group" "existing" {
  name = "rg-azuser9290_mml.local-yni5Y"
}

resource "azurerm_storage_account" "demo" {
  name                     = "tfgithubdemo92831"
  resource_group_name      = data.azurerm_resource_group.existing.name
  location                 = "East US"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    Environment = "Training"
    Project     = "GitHub-Actions"
  }
}
