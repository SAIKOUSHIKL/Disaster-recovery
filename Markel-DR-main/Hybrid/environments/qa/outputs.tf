output "resource_group_id" {
  description = "Resource ID of the deployed resource group."
  value       = module.resource_group.resource_group_id
}

output "resource_group_name" {
  description = "Name of the deployed resource group."
  value       = module.resource_group.resource_group_name
}

output "resource_group_location" {
  description = "Region of the deployed resource group."
  value       = module.resource_group.resource_group_location
}
