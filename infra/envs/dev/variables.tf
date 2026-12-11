variable "subscription_id" {
  description = "Azure subscription to deploy into."
  type        = string
}

variable "suffix" {
  description = "Unique learner or cohort suffix used in resource names to avoid collisions."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,12}$", var.suffix))
    error_message = "The suffix must be 3-12 lowercase letters or numbers."
  }
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "southeastasia"
}

variable "acr_sku" {
  description = "SKU of the container registry."
  type        = string
  default     = "Basic"
}

variable "aks_node_vm_size" {
  description = "VM size for the AKS default node pool."
  type        = string
  default     = "Standard_D2s_v6"
}

variable "aks_node_count" {
  description = "Number of nodes in the AKS default node pool."
  type        = number
  default     = 1
}

variable "github_repository" {
  description = "GitHub repository (owner/name) allowed to publish images to ACR."
  type        = string
}

variable "github_branch" {
  description = "Branch whose workflows can use the GitHub Actions identity."
  type        = string
  default     = "main"
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default = {
    environment = "dev"
    workload    = "platform-pulse"
  }
}

variable "max_surge" {
  description = "Maximum surge for AKS node pool upgrades."
  type        = string
  default     = "10%"
}

variable "drain_timeout_in_minutes" {
  description = "Drain timeout for AKS node pool upgrades in minutes."
  type        = number
  default     = 0
}

variable "node_soak_duration_in_minutes" {
  description = "Node soak duration for AKS node pool upgrades in minutes."
  type        = number
  default     = 0
}