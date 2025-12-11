resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "random_string" "random" {
  length  = 6
  special = false
  upper   = false
}

# Storage Account
resource "azurerm_storage_account" "sa" {
  name                     = "stlab${random_string.random.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_replication_type
}

# Blob Container
resource "azurerm_storage_container" "container" {
  name                  = "public-files"
  storage_account_name  = azurerm_storage_account.sa.name
  container_access_type = "blob"
}

# File Share
resource "azurerm_storage_share" "fs" {
  name                 = "myfileshare"
  storage_account_name = azurerm_storage_account.sa.name
  quota                = 50
}
