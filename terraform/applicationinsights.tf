resource "azurerm_application_insights" "appi" {

  name                = "appi-banking-prod"

  location            = azurerm_resource_group.rg.location

  resource_group_name = azurerm_resource_group.rg.name

  workspace_id = azurerm_log_analytics_workspace.law.id

  application_type = "web"

  tags = local.common_tags
}