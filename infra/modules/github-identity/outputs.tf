output "id" {
  description = "ID of the managed identity."
  value       = azurerm_user_assigned_identity.this.id
}

output "client_id" {
  description = "Client ID to set as AZURE_CLIENT_ID in GitHub Actions."
  value       = azurerm_user_assigned_identity.this.client_id
}

output "principal_id" {
  description = "Object ID of the managed identity."
  value       = azurerm_user_assigned_identity.this.principal_id
}

output "tenant_id" {
  description = "Tenant ID to set as AZURE_TENANT_ID in GitHub Actions."
  value       = azurerm_user_assigned_identity.this.tenant_id
}
