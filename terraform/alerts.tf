resource "azurerm_monitor_metric_alert" "aks_cpu" {

  name                = "aks-cpu-alert"

  resource_group_name = azurerm_resource_group.rg.name

  scopes = [
    azurerm_kubernetes_cluster.aks.id
  ]

  description = "AKS CPU usage above 80%"

  severity = 2

  frequency   = "PT5M"

  window_size = "PT5M"

  criteria {

    metric_namespace = "Microsoft.ContainerService/managedClusters"

    metric_name = "node_cpu_usage_percentage"

    aggregation = "Average"

    operator = "GreaterThan"

    threshold = 80
  }

  action {

    action_group_id = azurerm_monitor_action_group.ops.id
  }
}

resource "azurerm_monitor_metric_alert" "aks_memory" {

  name                = "aks-memory-alert"

  resource_group_name = azurerm_resource_group.rg.name

  scopes = [
    azurerm_kubernetes_cluster.aks.id
  ]

  description = "AKS memory usage above 80%"

  severity = 2

  frequency   = "PT5M"

  window_size = "PT5M"

  criteria {

    metric_namespace = "Microsoft.ContainerService/managedClusters"

    metric_name = "node_memory_working_set_percentage"

    aggregation = "Average"

    operator = "GreaterThan"

    threshold = 80
  }

  action {

    action_group_id = azurerm_monitor_action_group.ops.id
  }
}

// resource "azurerm_monitor_metric_alert" "aml_health" {

//   name                = "aml-health-alert"

//   resource_group_name = azurerm_resource_group.rg.name

//   scopes = [
//     azurerm_machine_learning_workspace.aml.id
//   ]

//   description = "AML workspace monitoring"

//   severity = 3

//   frequency   = "PT5M"

//   window_size = "PT5M"

//   criteria {

//     metric_namespace = "Microsoft.MachineLearningServices/workspaces"

//     metric_name = "Requests"

//     aggregation = "Total"

//     operator = "GreaterThan"

//     threshold = 1000
//   }

//   action {

//     action_group_id = azurerm_monitor_action_group.ops.id
//   }
// }

