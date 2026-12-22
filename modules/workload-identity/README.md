# GitHub Actions Workload Identity Federation module

Creates one GitHub OIDC workload identity pool/provider and grants `roles/iam.workloadIdentityUser` on one existing deployment service account to one repository ID. The provider condition restricts tokens by numeric organization ID, numeric repository ID, exact Git ref, and exact protected GitHub environment. No service-account key is created.

## Requirements and inputs

Terraform 1.7 or later (below 2.0) and Google provider 8.12 or later (below 9.0). The target project and deployment service account must already exist. Inputs require the project ID, numeric GitHub owner and repository IDs, exact ref (for example `refs/heads/main`), protected GitHub environment, and service-account email. Pool/provider IDs and display metadata have validated defaults.

Google recommends stable `repository_id` and `repository_owner_id` claims because owner and repository names can be reused; this module uses the numeric IDs in the condition and service-account principal set ([Google deployment pipeline WIF guidance](https://docs.cloud.google.com/iam/docs/workload-identity-federation-with-deployment-pipelines)). Set GitHub's protected deployment environment on the calling workflow and require reviewers as appropriate. The condition rejects tokens that do not contain the exact environment and ref. Do not use a wildcard branch, fork, pull-request ref, or organization-wide principal set.

## Example

```hcl
module "github_deployment_identity" {
  source = "../../modules/workload-identity"

  project_id            = var.project_id
  github_owner_id       = var.github_owner_id
  github_repository_id  = var.github_repository_id
  github_ref            = "refs/heads/main"
  github_environment    = "gcp-dev"
  service_account_email = module.deployer_identity.email
}
```

The IDs must be verified from the GitHub API during onboarding. The existing service account should have only the permissions needed by its deployment workflow. This module grants only the impersonation relationship; it does not grant project-level runtime or deployment roles.

## Authentication dependency

A trusted, already authenticated GCP bootstrap principal must create the pool/provider and service-account binding first. Until that bootstrap is approved and completed, GitHub Actions cannot exchange its OIDC token. Do not replace this dependency with a persistent JSON service-account key. Configure the workflow's `id-token: write` permission and use `google-github-actions/auth` with the output `provider_name` and service-account email.

The bootstrap identity needs permissions to create/update/delete workload identity pools/providers and to set the IAM policy on the target service account. Choose the narrowest available predefined/custom role after reviewing the current Google IAM permissions for the account's policy; do not grant broad project Owner to the CI identity.

## Cost, lifecycle, and scope

The module provisions identity configuration only; it creates no compute, storage, or runtime service. Review current account pricing and audit-log behavior before onboarding. Destroy removes the federation configuration and impersonation binding; it does not delete the existing service account. Do not disable or destroy a shared pool until all dependent workflows have migrated.

## Local validation

```sh
terraform -chdir=modules/workload-identity init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/workload-identity validate -no-color
terraform -chdir=modules/workload-identity test -no-color
```

Tests use a mocked Google provider and make no cloud requests or IAM changes. A passing test is not evidence of live GitHub-to-GCP token exchange; verify the claim mapping in a dedicated onboarding project only after explicit provisioning approval.

The platform bootstrap also sets `github_workflow_ref` to the caller path and protected branch, and `github_job_workflow_ref` to the exact reusable workflow path and full SHA. Use separate pools for plan and apply to isolate same-repository identities.
