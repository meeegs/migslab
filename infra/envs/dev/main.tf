module "resource_group" {
  source = "../../modules/resource-group"

  name     = "rg-migscreencia"
  location = "southeastasia"
  tags     = var.tags
}

module "container_registry" {
  source = "../../modules/container-registry"

  name                = "acrplatformpulse${var.suffix}01"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  sku                 = var.acr_sku
  tags                = var.tags
}

module "kubernetes_cluster" {
  source = "../../modules/kubernetes-cluster"

  name                = "aks-platform-pulse-${var.suffix}"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  dns_prefix          = "platform-pulse-${var.suffix}"
  node_vm_size        = var.aks_node_vm_size
  node_count          = var.aks_node_count
  tags                = var.tags
  max_surge           = var.max_surge
}

module "flux_gitops" {
  source = "../../modules/flux-gitops"

  cluster_id     = module.kubernetes_cluster.id
  name           = "platform-pulse"
  namespace      = "flux-config"
  repository_url = "https://github.com/${var.github_repository}.git"
  branch         = "main"
  path           = "./gitops/clusters/dev"
}

# Cluster image-pull identity: kubelet gets AcrPull scoped to this registry only.
resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                            = module.container_registry.id
  role_definition_name             = "AcrPull"
  principal_id                     = module.kubernetes_cluster.kubelet_identity_object_id
  skip_service_principal_aad_check = true
}

# CI publishing identity: separate principal with AcrPush scoped to this registry only.
module "github_identity" {
  source = "../../modules/github-identity"

  name                = "id-github-platform-pulse-${var.suffix}"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  github_repository   = var.github_repository
  github_branch       = var.github_branch
  acr_id              = module.container_registry.id
  tags                = var.tags
}
