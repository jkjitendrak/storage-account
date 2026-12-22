terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "storage" {
  name     = "rg-storage-demo"
  location = "centralindia"
}

resource "azurerm_storage_account" "main" {
  name                     = "stblobdemo12345" # Globally unique, 3-24 lowercase letters/numbers
  resource_group_name      = azurerm_resource_group.storage.name
  location                 = azurerm_resource_group.storage.location
  account_kind             = "StorageV2"
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}

resource "azurerm_storage_container" "blob" {
  name                  = "mycontainer"
  storage_account_id    = azurerm_storage_account.main.id
  container_access_type = "private"
}
echo "hello"
