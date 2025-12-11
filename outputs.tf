output "storage_account_name" {
  value = azurerm_storage_account.sa.name
}

output "container_url" {
  value = "${azurerm_storage_account.sa.primary_blob_endpoint}${azurerm_storage_container.container.name}"
}
