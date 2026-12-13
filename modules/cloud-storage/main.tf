resource "google_storage_bucket" "this" {
  #checkov:skip=CKV_GCP_62: Cloud Storage Data Access audit logs are configured centrally by cloud-foundation; legacy per-bucket usage logging is intentionally not duplicated here.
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
