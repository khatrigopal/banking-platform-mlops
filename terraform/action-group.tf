resource "azurerm_monitor_action_group" "ops" {

  name                = "banking-action-group"

  resource_group_name = azurerm_resource_group.rg.name

  short_name          = "bankops"

  email_receiver {

    name          = "GopalKhatri"

    email_address = "azurekhatri.gopal@gmail.com"
  }

  tags = local.common_tags
}