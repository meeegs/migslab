output "extension_id" {
  description = "ID of the AKS Flux extension."
  value       = azurerm_kubernetes_cluster_extension.this.id
}

output "configuration_id" {
  description = "ID of the Azure Flux configuration."
  value       = azurerm_kubernetes_flux_configuration.this.id
}
