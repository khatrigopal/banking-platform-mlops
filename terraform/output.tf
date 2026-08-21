output "storage_account_name" {
  value = azurerm_storage_account.storage.name
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "acr_login_server" {
  value = azurerm_container_registry.acr.login_server
}

output "keyvault_name" {
  value = azurerm_key_vault.kv.name
}

output "application_insights_name" {
  value = azurerm_application_insights.appi.name
}

output "action_group_id" {

  value = azurerm_monitor_action_group.ops.id
}

output "log_analytics_name" {
  value = azurerm_log_analytics_workspace.law.name
}

output "aml_workspace_name" {
  value = azurerm_machine_learning_workspace.aml.name
}

output "openai_endpoint" {
  value = azurerm_cognitive_account.openai.endpoint
}

output "aks_name" {
  value = azurerm_kubernetes_cluster.aks.name
}

// output "application_gateway_ip" {
//   value = azurerm_public_ip.appgw.ip_address
// }