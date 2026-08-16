variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string

  validation {
    condition     = length(trimspace(var.resource_group_name)) > 0
    error_message = "resource_group_name must not be empty."
  }
}

variable "location" {
  description = "Azure region in which the Resource Group is created."
  type        = string

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "location must not be empty."
  }
}

variable "managed_by" {
  description = "Optional resource or application ID that manages the Resource Group."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags applied to the Resource Group."
  type        = map(string)
  default     = {}
}
