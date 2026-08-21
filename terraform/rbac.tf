resource "azurerm_role_assignment" "aks_acr" {

  scope = azurerm_container_registry.acr.id

  role_definition_name = "AcrPull"

  principal_id =
    azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
}

resource "azurerm_role_assignment" "aml_kv" {

  scope                = azurerm_key_vault.kv.id

  role_definition_name = "Key Vault Secrets User"

  principal_id = azurerm_machine_learning_workspace.aml.identity[0].principal_id
}