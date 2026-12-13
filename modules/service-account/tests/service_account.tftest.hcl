mock_provider "google" {}

run "creates_a_named_account_without_keys" {
  command = plan

  variables {
    project_id   = "guild-sandbox-12345"
    account_id   = "guild-runtime"
    display_name = "Guild runtime"
    description  = "Runtime identity for one Guild application."
  }

  assert {
    condition     = google_service_account.this.account_id == "guild-runtime"
    error_message = "The service account ID should match the explicitly requested ID."
  }

  assert {
    condition     = google_service_account.this.disabled == false
    error_message = "A normal runtime identity should be created enabled."
  }
}

run "rejects_an_invalid_account_id" {
  command = plan

  variables {
    project_id   = "guild-sandbox-12345"
    account_id   = "Invalid ID"
    display_name = "Guild runtime"
  }

  expect_failures = [var.account_id]
}
