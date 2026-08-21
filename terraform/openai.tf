resource "azurerm_cognitive_account" "openai" {

  name = var.openai_name

  location = "swedencentral"

  resource_group_name = azurerm_resource_group.rg.name

  kind = "OpenAI"

  sku_name = "S0"

  tags = local.common_tags
}