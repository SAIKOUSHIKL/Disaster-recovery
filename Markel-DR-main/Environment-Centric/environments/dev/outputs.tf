output "resource_group_id" {
  description = "Resource ID returned by the Resource Group module."
  value       = module.resource_group.resource_group_id
}

output "resource_group_name" {
  description = "Resource Group name returned by the module."
  value       = module.resource_group.resource_group_name
}

output "resource_group_location" {
  description = "Resource Group region returned by the module."
  value       = module.resource_group.resource_group_location
}
