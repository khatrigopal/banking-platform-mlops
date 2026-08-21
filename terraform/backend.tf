terraform {

  backend "azurerm" {

    resource_group_name  = "rg-tfstate"

    storage_account_name = "sttfstatekhatri001"

    container_name       = "tfstate"

    key                  = "banking-platform-churn-dev.tfstate"
  }
}