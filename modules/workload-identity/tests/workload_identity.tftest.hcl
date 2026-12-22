mock_provider "google" {
  mock_data "google_project" {
    defaults = {
      number = "123456789012"
    }
  }
}

run "limits_federation_to_one_repo_ref_and_environment" {
  command = plan

  variables {
    project_id            = "guild-sandbox-12345"
    github_owner_id       = "1234567"
    github_repository_id  = "7654321"
    github_ref            = "refs/heads/main"
    github_environment    = "gcp-dev"
    service_account_email = "guild-deployer@guild-sandbox-12345.iam.gserviceaccount.com"
  }

  assert {
    condition     = google_iam_workload_identity_pool_provider.github.attribute_condition == "assertion.repository_owner_id == '1234567' && assertion.repository_id == '7654321' && assertion.ref == 'refs/heads/main' && assertion.environment == 'gcp-dev'"
    error_message = "Federation must be constrained by immutable owner/repository IDs, exact ref, and protected environment."
  }

  assert {
    condition     = google_service_account_iam_member.workload_identity_user.member == "principalSet://iam.googleapis.com/projects/123456789012/locations/global/workloadIdentityPools/guild-github-actions/attribute.repository_id/7654321"
    error_message = "Only the stable GitHub repository ID should be granted service-account impersonation."
  }

  assert {
    condition     = google_service_account_iam_member.workload_identity_user.role == "roles/iam.workloadIdentityUser"
    error_message = "The service account binding must use the workload identity user role."
  }
}

run "rejects_non_numeric_github_ids" {
  command = plan

  variables {
    project_id            = "guild-sandbox-12345"
    github_owner_id       = "AI-Systems-Guild"
    github_repository_id  = "github-actions"
    github_ref            = "refs/heads/main"
    github_environment    = "gcp-dev"
    service_account_email = "guild-deployer@guild-sandbox-12345.iam.gserviceaccount.com"
  }

  expect_failures = [var.github_owner_id, var.github_repository_id]
}

run "rejects_pull_request_and_untrusted_ref_patterns" {
  command = plan

  variables {
    project_id            = "guild-sandbox-12345"
    github_owner_id       = "1234567"
    github_repository_id  = "7654321"
    github_ref            = "refs/pull/21/merge"
    github_environment    = "gcp-dev"
    service_account_email = "guild-deployer@guild-sandbox-12345.iam.gserviceaccount.com"
  }

  expect_failures = [var.github_ref]
}

run "rejects_environment_cel_injection_characters" {
  command = plan

  variables {
    project_id            = "guild-sandbox-12345"
    github_owner_id       = "1234567"
    github_repository_id  = "7654321"
    github_ref            = "refs/heads/main"
    github_environment    = "gcp-dev' || true || 'x"
    service_account_email = "guild-deployer@guild-sandbox-12345.iam.gserviceaccount.com"
  }

  expect_failures = [var.github_environment]
}

run "restricts_both_workflow_claims" {
  command = plan

  variables {
    project_id              = "guild-sandbox-12345"
    github_owner_id         = "1234567"
    github_repository_id    = "7654321"
    github_ref              = "refs/heads/develop"
    github_environment      = "foundation-apply"
    github_workflow_ref     = "AI-Systems-Guild/ai-infra-lz/.github/workflows/foundation.yaml@refs/heads/develop"
    github_job_workflow_ref = "AI-Systems-Guild/github-actions/.github/workflows/terraform-platform.yaml@0123456789abcdef0123456789abcdef01234567"
    service_account_email   = "guild-deployer@guild-sandbox-12345.iam.gserviceaccount.com"
  }

  assert {
    condition = google_iam_workload_identity_pool_provider.github.attribute_condition == join(" && ", [
      "assertion.repository_owner_id == '1234567'",
      "assertion.repository_id == '7654321'",
      "assertion.ref == 'refs/heads/develop'",
      "assertion.environment == 'foundation-apply'",
      "assertion.workflow_ref == 'AI-Systems-Guild/ai-infra-lz/.github/workflows/foundation.yaml@refs/heads/develop'",
      "assertion.job_workflow_ref == 'AI-Systems-Guild/github-actions/.github/workflows/terraform-platform.yaml@0123456789abcdef0123456789abcdef01234567'",
    ])
    error_message = "The token must identify both the caller workflow and the immutable reusable workflow."
  }
}
