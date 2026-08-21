resource "azurerm_machine_learning_workspace" "aml" {

  name                = var.aml_workspace_name

  location            = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

  application_insights_id = azurerm_application_insights.appi.id

  key_vault_id = azurerm_key_vault.kv.id

  storage_account_id = azurerm_storage_account.storage.id

  container_registry_id = azurerm_container_registry.acr.id

  identity {
    type = "SystemAssigned"
  }

  tags = local.common_tags
}