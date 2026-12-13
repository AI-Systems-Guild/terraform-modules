output "email" {
  description = "Email address of the created service account."
  value       = google_service_account.this.email
}

output "name" {
  description = "Fully qualified service account resource name."
  value       = google_service_account.this.name
}

output "unique_id" {
  description = "Immutable unique ID of the service account."
  value       = google_service_account.this.unique_id
}
