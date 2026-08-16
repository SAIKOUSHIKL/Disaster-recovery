variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
}

variable "location" {
  description = "Azure region in which the Resource Group is created."
  type        = string
}

variable "managed_by" {
  description = "Optional resource or application ID that manages the Resource Group."
  type        = string
  default     = null
}

variable "tags" {
  description = "Environment-specific Resource Group tags."
  type        = map(string)
  default     = {}
}
