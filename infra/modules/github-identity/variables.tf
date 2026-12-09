variable "name" {
  description = "Name of the user-assigned managed identity used by GitHub Actions."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to create the identity in."
  type        = string
}

variable "location" {
  description = "Azure region for the identity."
  type        = string
}

variable "github_repository" {
  description = "GitHub repository allowed to use the identity, in owner/name format."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.github_repository))
    error_message = "The repository must be in owner/name format."
  }
}

variable "github_branch" {
  description = "Branch whose workflows can exchange OIDC tokens for this identity."
  type        = string
  default     = "main"
}

variable "acr_id" {
  description = "ID of the container registry the identity can push to."
  type        = string
}

variable "tags" {
  description = "Tags to apply to the identity."
  type        = map(string)
  default     = {}
}
