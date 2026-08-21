resource "azurerm_machine_learning_compute_cluster" "cpu_cluster" {

  depends_on = [
    azurerm_machine_learning_workspace.aml
  ]

  name = "cpu-cluster"

  location = azurerm_resource_group.rg.location

  machine_learning_workspace_id = azurerm_machine_learning_workspace.aml.id

  vm_size = "Standard_DS2_v2"

  vm_priority = "Dedicated"

   scale_settings {
    min_node_count = 0
    max_node_count = 1
    scale_down_nodes_after_idle_duration = "PT15M"
  }
  

  identity {
    type = "SystemAssigned"
  }

  tags = local.common_tags
}