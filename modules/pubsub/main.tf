resource "google_pubsub_topic" "this" {
  #checkov:skip=CKV_GCP_83: The sandbox uses Google-managed encryption for test messages. CMEK is a separate key lifecycle decision.
  project                    = var.project_id
  name                       = var.name
  message_retention_duration = "86400s"

  message_storage_policy {
    allowed_persistence_regions = var.storage_regions
  }
}

resource "google_pubsub_subscription" "pull" {
  project                    = var.project_id
  name                       = var.subscription_name
  topic                      = google_pubsub_topic.this.id
  ack_deadline_seconds       = 30
  message_retention_duration = "86400s"
}
