mock_provider "google" {}

run "enables_the_explicit_service_set" {
  command = plan

  variables {
    project_id = "guild-sandbox-12345"
    services = [
      "artifactregistry.googleapis.com",
      "run.googleapis.com",
    ]
  }

  assert {
    condition     = toset(output.enabled_services) == toset(["artifactregistry.googleapis.com", "run.googleapis.com"])
    error_message = "The module should expose only the explicitly requested services in sorted order."
  }

  assert {
    condition     = google_project_service.enabled["run.googleapis.com"].disable_on_destroy == false
    error_message = "APIs should not be disabled on destroy unless the caller opts in."
  }
}

run "rejects_an_invalid_project_id" {
  command = plan

  variables {
    project_id = "Not a real project ID"
    services   = ["run.googleapis.com"]
  }

  expect_failures = [var.project_id]
}

run "rejects_an_empty_service_set" {
  command = plan

  variables {
    project_id = "guild-sandbox-12345"
    services   = []
  }

  expect_failures = [var.services]
}
