resource "google_cloud_scheduler_job" "this" {
  project   = var.project_id
  region    = var.region
  name      = var.name
  schedule  = var.schedule
  time_zone = var.time_zone
  paused    = var.paused

  pubsub_target {
    topic_name = var.topic_id
    data       = base64encode(var.message)
  }
}
