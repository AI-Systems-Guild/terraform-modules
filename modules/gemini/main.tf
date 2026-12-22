module "services" {
  source     = "../project-services"
  project_id = var.project_id
  services   = ["aiplatform.googleapis.com"]
}

resource "google_project_iam_member" "predict" {
  for_each = var.callers
  project  = var.project_id
  role     = "roles/aiplatform.user"
  member   = each.value

  lifecycle {
    precondition {
      condition     = can(regex("^(serviceAccount|group|user):[^[:space:]]+$", each.value))
      error_message = "Use an explicit serviceAccount, group, or user principal."
    }
  }

  depends_on = [module.services]
}
