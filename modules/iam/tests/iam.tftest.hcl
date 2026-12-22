mock_provider "google" {}

run "creates_only_the_explicit_member_grant" {
  command = plan

  variables {
    project_id = "guild-sandbox-12345"
    bindings = {
      "roles/run.invoker" = [
        "serviceAccount:guild-runtime@guild-sandbox-12345.iam.gserviceaccount.com",
      ]
    }
  }

  assert {
    condition     = length(google_project_iam_member.this) == 1
    error_message = "Only one explicitly supplied role/member grant should be planned."
  }
}

run "rejects_public_wildcard_members" {
  command = plan

  variables {
    project_id = "guild-sandbox-12345"
    bindings = {
      "roles/run.invoker" = ["allUsers"]
    }
  }

  expect_failures = [var.bindings]
}
