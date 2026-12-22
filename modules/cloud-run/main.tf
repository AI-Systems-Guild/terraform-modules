resource "google_cloud_run_v2_service" "this" {
  project             = var.project_id
  location            = var.region
  name                = var.name
  ingress             = var.ingress
  deletion_protection = true

  template {
    service_account = var.service_account
    scaling {
      min_instance_count = 0
      max_instance_count = 3
    }
    containers {
      image = var.image
    }
  }

  lifecycle {
    precondition {
      condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
      error_message = "Specify a container image by SHA-256 digest."
    }
  }
}
