output "name" {
  description = "Cloud Storage bucket name."
  value       = google_storage_bucket.this.name
}

output "url" {
  description = "gs:// URL of the bucket."
  value       = "gs://${google_storage_bucket.this.name}"
}

output "self_link" {
  description = "Canonical API self-link of the bucket."
  value       = google_storage_bucket.this.self_link
}
