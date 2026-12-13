mock_provider "google" {}

run "creates_private_versioned_bucket" {
  command = plan

  variables {
    project_id = "guild-sandbox-12345"
    name       = "guild-experiment-data-12345"
    location   = "us-central1"
    labels = {
      environment = "sandbox"
      owner       = "guild"
    }
  }

  assert {
    condition     = google_storage_bucket.this.uniform_bucket_level_access
    error_message = "Uniform bucket-level access must be enabled."
  }

  assert {
    condition     = google_storage_bucket.this.public_access_prevention == "enforced"
    error_message = "Public access prevention must be enforced."
  }

  assert {
    condition     = google_storage_bucket.this.versioning[0].enabled
    error_message = "Object versioning should be enabled by default."
  }

  assert {
    condition     = google_storage_bucket.this.force_destroy == false
    error_message = "The module must not allow Terraform to force-delete a non-empty bucket."
  }
}

run "rejects_invalid_bucket_name" {
  command = plan

  variables {
    project_id = "guild-sandbox-12345"
    name       = "Google-Data"
    location   = "us-central1"
  }

  expect_failures = [var.name]
}

run "rejects_unknown_storage_class" {
  command = plan

  variables {
    project_id    = "guild-sandbox-12345"
    name          = "guild-experiment-data-12345"
    location      = "us-central1"
    storage_class = "FASTEST"
  }

  expect_failures = [var.storage_class]
}
