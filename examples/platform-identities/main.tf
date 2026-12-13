module "runtime_identity" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "guild-runtime"
  display_name = "Guild runtime identity"
  description  = "Example workload identity; review purpose and access before use."
}

module "runtime_iam" {
  source = "../../modules/iam"

  project_id = var.project_id
  bindings = {
    "roles/logging.logWriter" = [
      "serviceAccount:${module.runtime_identity.email}",
    ]
  }
}
