variable "cluster_id" {
  description = "ID of the AKS cluster on which Flux will be installed."
  type        = string
}

variable "name" {
  description = "Name of the Flux configuration and its Kustomization."
  type        = string
}

variable "namespace" {
  description = "Namespace for the Flux configuration objects."
  type        = string
}

variable "repository_url" {
  description = "HTTPS URL of the public Git repository containing Kubernetes manifests."
  type        = string
}

variable "branch" {
  description = "Git branch to reconcile."
  type        = string
}

variable "path" {
  description = "Path within the repository containing the Kustomize manifests."
  type        = string
}
