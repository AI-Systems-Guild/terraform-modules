output "project_id" {
  description = "Project ID receiving the API enablement resources."
  value       = var.project_id
}

output "enabled_services" {
  description = "Sorted API service names managed by this module."
  value       = sort(tolist(var.services))
}

output "service_resource_ids" {
  description = "Resource IDs for the managed API service resources."
  value       = { for service, resource in google_project_service.enabled : service => resource.id }
}
