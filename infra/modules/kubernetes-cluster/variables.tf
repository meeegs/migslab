variable "name" {
  description = "Name of the AKS cluster."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to create the AKS cluster in."
  type        = string
}

variable "location" {
  description = "Azure region for the AKS cluster."
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS API server."
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version. Null uses the AKS default."
  type        = string
  default     = null
}

variable "node_vm_size" {
  description = "VM size for the default node pool."
  type        = string
  default     = "Standard_D2s_v5"
}

variable "node_count" {
  description = "Number of nodes in the default node pool."
  type        = number
  default     = 1
}

variable "subnet_id" {
  description = "Subnet ID for the default node pool. Null lets AKS create a managed virtual network."
  type        = string
  default     = null
}

variable "pod_cidr" {
  description = "CIDR for pod IPs. Must not overlap the virtual network or service CIDR."
  type        = string
  default     = "192.168.0.0/16"
}

variable "service_cidr" {
  description = "CIDR for Kubernetes services. Must not overlap the virtual network or pod CIDR."
  type        = string
  default     = "172.16.0.0/16"
}

variable "dns_service_ip" {
  description = "IP for the cluster DNS service. Must be inside service_cidr."
  type        = string
  default     = "172.16.0.10"
}

variable "tags" {
  description = "Tags to apply to the AKS cluster."
  type        = map(string)
  default     = {}
}

variable "max_surge" {
  description = "Maximum surge for node pool upgrades."
  type        = string
  default     = "10%"
}