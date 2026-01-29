resource "azurerm_resource_group" "resource_group_name" {
  name     = "rg1"
  location = "West Europe"
}

resource "azurerm_storage_account" "stg" {
  name                     = "storageaccountname"
  resource_group_name      = "rg1"
  location                 = "West Europe"
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "staging"
  }
}