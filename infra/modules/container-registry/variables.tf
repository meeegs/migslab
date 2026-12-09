variable "name" {
  description = "Name of the container registry. Must be globally unique, 5-50 alphanumeric characters."
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z0-9]{5,50}$", var.name))
    error_message = "The registry name must be 5-50 alphanumeric characters."
  }
}

variable "resource_group_name" {
  description = "Name of the resource group to create the container registry in."
  type        = string
}

variable "location" {
  description = "Azure region for the container registry."
  type        = string
}

variable "sku" {
  description = "SKU of the container registry."
  type        = string
  default     = "Basic"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku)
    error_message = "The SKU must be Basic, Standard, or Premium."
  }
}

variable "tags" {
  description = "Tags to apply to the container registry."
  type        = map(string)
  default     = {}
}
