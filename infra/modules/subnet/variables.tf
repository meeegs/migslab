variable "name" {
  description = "Name of the subnet."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group containing the virtual network."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the virtual network to create the subnet in."
  type        = string
}

variable "address_prefixes" {
  description = "Address prefixes (CIDR) for the subnet."
  type        = list(string)
}
