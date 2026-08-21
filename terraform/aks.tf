// resource "azurerm_kubernetes_cluster" "aks" {

//   name                = var.aks_name

//   location            = azurerm_resource_group.rg.location

//   resource_group_name = azurerm_resource_group.rg.name

//   dns_prefix = "banking"

//   default_node_pool {

//     name = "system"

//     node_count = 1

//     vm_size = "Standard_B2s_v2"

//     vnet_subnet_id = azurerm_subnet.aks.id
//   }

//   identity {
//     type = "SystemAssigned"
//   }

//   oms_agent {
//     log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id
//   }

//   network_profile {

//     network_plugin = "azure"

//     network_policy = "azure"

//     load_balancer_sku = "standard"

//     service_cidr = "172.16.0.0/16"

//     dns_service_ip = "172.16.0.10"
//   }

//   tags = local.common_tags
// }