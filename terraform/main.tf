resource "azurerm_resource_group" "rg" {

  name     = "rg-banking-prod"
  location = local.location

  tags = local.common_tags
}