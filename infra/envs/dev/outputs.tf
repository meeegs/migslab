output "resource_group_name" {
  value = module.resource_group.name
}

output "acr_name" {
  value = module.container_registry.name
}

output "acr_login_server" {
  value = module.container_registry.login_server
}

output "aks_name" {
  value = module.kubernetes_cluster.name
}

output "github_client_id" {
  description = "Set as AZURE_CLIENT_ID in GitHub Actions."
  value       = module.github_identity.client_id
}

output "github_tenant_id" {
  description = "Set as AZURE_TENANT_ID in GitHub Actions."
  value       = module.github_identity.tenant_id
}
