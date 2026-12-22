output "pool_name" {
  description = "Fully qualified workload identity pool name, using the owning project number."
  value       = google_iam_workload_identity_pool.github.name
}

output "provider_name" {
  description = "Full workload identity provider resource name for google-github-actions/auth."
  value       = google_iam_workload_identity_pool_provider.github.name
}

output "principal_set" {
  description = "Stable repository-ID principal set bound to the deployment service account."
  value       = "principalSet://iam.googleapis.com/projects/${data.google_project.target.number}/locations/global/workloadIdentityPools/${var.pool_id}/attribute.repository_id/${var.github_repository_id}"
}

output "service_account_iam_member" {
  description = "The narrowly scoped Workload Identity User IAM member resource ID."
  value       = google_service_account_iam_member.workload_identity_user.id
}
