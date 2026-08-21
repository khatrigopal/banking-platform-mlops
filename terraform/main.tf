resource "azurerm_resource_group" "rg" {

  name     = "rg-banking-prod"
  location = var.location

  tags = local.common_tags
}