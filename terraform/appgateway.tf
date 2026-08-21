// resource "azurerm_public_ip" "appgw" {

//   name = "pip-banking-prod"

//   location = azurerm_resource_group.rg.location

//   resource_group_name = azurerm_resource_group.rg.name

//   allocation_method = "Static"

//   sku = "Standard"

//   tags = local.common_tags
// }

// resource "azurerm_application_gateway" "appgw" {

//   name                = "agw-banking-prod"

//   location            = azurerm_resource_group.rg.location

//   resource_group_name = azurerm_resource_group.rg.name

//   sku {

//     name = "WAF_v2"

//     tier = "WAF_v2"

//     capacity = 1
//   }

//   gateway_ip_configuration {

//     name = "gateway-ip-config"

//     subnet_id = azurerm_subnet.appgw.id
//   }

//   frontend_ip_configuration {

//     name = "frontend-ip"

//     public_ip_address_id = azurerm_public_ip.appgw.id
//   }

//   frontend_port {

//     name = "http"

//     port = 80
//   }
// }