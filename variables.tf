variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Main resource group name"
  type        = string
}

variable "vm_name" {
  description = "Virtual machine name"
  type        = string
}

variable "admin_username" {
  description = "Admin username for Linux VM"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "vnet_cidr" {
  description = "VNet CIDR"
  type        = string
}

variable "subnet_a_name" {
  description = "Subnet A name"
  type        = string
}

variable "subnet_a_cidr" {
  description = "Subnet A CIDR"
  type        = string
}

variable "subnet_b_name" {
  description = "Subnet B name"
  type        = string
}

variable "subnet_b_cidr" {
  description = "Subnet B CIDR"
  type        = string
}

variable "nsg_name" {
  description = "Network Security Group name"
  type        = string
}

variable "public_ip_name" {
  description = "Public IP name"
  type        = string
}

variable "nic_name" {
  description = "Network Interface name"
  type        = string
}

variable "web_port" {
  description = "Custom Apache port"
  type        = number
}

variable "server_name" {
  description = "Apache ServerName"
  type        = string
}

variable "document_root" {
  description = "Apache DocumentRoot"
  type        = string
}

variable "environment" {
  description = "Environment tag"
  type        = string
}

variable "project" {
  description = "Project tag"
  type        = string
}

variable "owner" {
  description = "Owner tag"
  type        = string
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_D2s_v3"
}
