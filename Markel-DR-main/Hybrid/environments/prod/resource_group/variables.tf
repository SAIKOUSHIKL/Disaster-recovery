variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
}

variable "managed_by" {
  description = "Optional resource or application ID that manages the resource group."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags passed to the reusable resource group module."
  type        = map(string)
  default     = {}
}
