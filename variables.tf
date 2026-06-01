variable "resource_group_name" {
  description = "Nazwa Resource Group"
  type        = string
  default     = "rg-projekt-vm-ne"
}

variable "location" {
  description = "Region Azure"
  type        = string
  default     = "norwayeast"
}

variable "windows_admin_password" {
  description = "Hasło administratora Windows VM (min 12 znaków, mieszane)"
  type        = string
  sensitive   = true
}
