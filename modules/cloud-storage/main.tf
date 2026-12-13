resource "google_storage_bucket" "this" {
  #checkov:skip=CKV_GCP_62: Project-wide Cloud Audit Logs belong to cloud-foundation, which is not implemented yet; this module intentionally omits legacy per-bucket usage logging.
  project                     = var.project_id
  name                        = var.name
  location                    = var.location
  storage_class               = var.storage_class
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false
  labels                      = var.labels

  versioning {
    enabled = var.versioning_enabled
  }
}
