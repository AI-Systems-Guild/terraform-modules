module "deployer_identity" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "guild-deployer"
  display_name = "Guild deployment identity"
  description  = "Example GitHub Actions deployment identity; grant only approved deployment roles."
}

module "github_deployment_identity" {
  source = "../../modules/workload-identity"

  project_id            = var.project_id
  github_owner_id       = var.github_owner_id
  github_repository_id  = var.github_repository_id
  github_ref            = "refs/heads/main"
  github_environment    = "gcp-dev"
  service_account_email = module.deployer_identity.email
}

output "workload_identity_provider" {
  description = "Configure this value as GCP_WIF_PROVIDER in a protected GitHub environment after bootstrap."
  value       = module.github_deployment_identity.provider_name
}

output "deployer_service_account" {
  description = "Configure this value as GCP_DEPLOYER_SERVICE_ACCOUNT after bootstrap."
  value       = module.deployer_identity.email
}
