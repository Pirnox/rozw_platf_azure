variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
  default     = "rg-projekt-vm-ne"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "norwayeast"
}

variable "windows_admin_password" {
  description = "Windows VM administrator password (min 12 chars, mixed case)"
  type        = string
  sensitive   = true
}

variable "vm_size" {
  description = "Rozmiar VM"
  type        = string
  default     = "Standard_B2s_v2"
}