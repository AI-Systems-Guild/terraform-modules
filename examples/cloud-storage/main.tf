module "experiment_data" {
  source = "../../modules/cloud-storage"

  project_id = var.project_id
  name       = var.bucket_name
  location   = var.region
  labels = {
    environment = var.environment
    owner       = "ai-systems-guild"
  }
}
