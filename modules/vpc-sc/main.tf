resource "google_access_context_manager_service_perimeter" "this" {
  parent                    = var.access_policy
  name                      = "${var.access_policy}/servicePerimeters/${var.name}"
  title                     = var.name
  use_explicit_dry_run_spec = true

  spec {
    resources           = [for number in var.project_numbers : "projects/${number}"]
    restricted_services = var.restricted_services
  }
}
