resource "azurerm_storage_account" "storage" {

  name                     = var.storage_account_name

  resource_group_name      = azurerm_resource_group.rg.name

  location                 = azurerm_resource_group.rg.location

  account_tier             = "Standard"

  account_replication_type = "GRS"

  min_tls_version          = "TLS1_2"

  https_traffic_only_enabled = true

  allow_nested_items_to_be_public = false

  tags = local.common_tags
}