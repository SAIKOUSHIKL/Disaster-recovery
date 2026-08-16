output "resource_group_id" {
  description = "Resource ID returned by the reusable module."
  value       = module.resource_group.resource_group_id
}

output "resource_group_name" {
  description = "Resource group name returned by the reusable module."
  value       = module.resource_group.resource_group_name
}

output "resource_group_location" {
  description = "Resource group location returned by the reusable module."
  value       = module.resource_group.resource_group_location
}
