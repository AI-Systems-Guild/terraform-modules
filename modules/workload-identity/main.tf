data "google_project" "target" {
  project_id = var.project_id
}

resource "google_iam_workload_identity_pool" "github" {
  project                   = var.project_id
  workload_identity_pool_id = var.pool_id
  display_name              = var.pool_display_name
  description               = var.pool_description
  disabled                  = var.disabled
}

resource "google_iam_workload_identity_pool_provider" "github" {
  #checkov:skip=CKV_GCP_125: Condition validates immutable IDs, exact ref, and protected environment; mock tests assert the full CEL expression because Checkov cannot evaluate this interpolation.
  project                            = var.project_id
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = var.provider_id
  display_name                       = var.provider_display_name
  description                        = var.provider_description
  disabled                           = var.disabled

  attribute_mapping = {
    "google.subject"                = "assertion.sub"
    "attribute.repository_id"       = "assertion.repository_id"
    "attribute.repository_owner_id" = "assertion.repository_owner_id"
    "attribute.ref"                 = "assertion.ref"
    "attribute.environment"         = "assertion.environment"
  }

  attribute_condition = join(" && ", concat([
    "assertion.repository_owner_id == '${var.github_owner_id}'",
    "assertion.repository_id == '${var.github_repository_id}'",
    "assertion.ref == '${var.github_ref}'",
    "assertion.environment == '${var.github_environment}'",
    ],
    var.github_workflow_ref == "" ? [] : ["assertion.workflow_ref == '${var.github_workflow_ref}'"],
    var.github_job_workflow_ref == "" ? [] : ["assertion.job_workflow_ref == '${var.github_job_workflow_ref}'"],
  ))

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}

resource "google_service_account_iam_member" "workload_identity_user" {
  service_account_id = "projects/${var.project_id}/serviceAccounts/${var.service_account_email}"
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/projects/${data.google_project.target.number}/locations/global/workloadIdentityPools/${var.pool_id}/attribute.repository_id/${var.github_repository_id}"
}
