output "id" {
  description = "ID of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "name" {
  description = "Name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "identity_principal_id" {
  description = "Principal ID of the cluster's system-assigned identity, used to grant Network Contributor on a custom subnet."
  value       = azurerm_kubernetes_cluster.this.identity[0].principal_id
}

output "kubelet_identity_object_id" {
  description = "Object ID of the kubelet managed identity, used to grant AcrPull."
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}

output "node_resource_group" {
  description = "Name of the resource group containing the AKS nodes."
  value       = azurerm_kubernetes_cluster.this.node_resource_group
}
