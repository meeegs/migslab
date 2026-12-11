resource "azurerm_kubernetes_cluster_extension" "this" {
  name              = "flux"
  cluster_id        = var.cluster_id
  extension_type    = "microsoft.flux"
  release_namespace = "flux-system"
}

resource "azurerm_kubernetes_flux_configuration" "this" {
  name       = var.name
  cluster_id = var.cluster_id
  namespace  = var.namespace
  scope      = "cluster"

  git_repository {
    url                      = var.repository_url
    reference_type           = "branch"
    reference_value          = var.branch
    sync_interval_in_seconds = 60
  }

  kustomizations {
    name                       = var.name
    path                       = var.path
    sync_interval_in_seconds   = 60
    garbage_collection_enabled = false
  }

  depends_on = [azurerm_kubernetes_cluster_extension.this]
}
