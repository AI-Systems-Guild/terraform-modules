# service-account Terraform module

Creates one Google Cloud service account identity. It creates no keys and grants no roles. Keep identity creation separate from IAM grants so reviewers can assess each permission independently.

## Requirements

- Terraform 1.7 or later, below 2.0.
- Google provider 8.12 or later, below 9.0; repository test/example roots lock provider 8.12.0.
- A real apply would require an authenticated principal permitted to create service accounts. No live project has been accessed.

## Inputs and outputs

Required: `project_id`, `account_id`, `display_name`. Optional: `description` (empty by default) and `disabled` (false by default). Project and account IDs are validated; the display name must be non-empty and description is capped at 256 characters.

Outputs are `email`, `name`, and `unique_id`. No private key output or key resource exists.

## Validation

```sh
terraform -chdir=modules/service-account init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/service-account validate -no-color
terraform -chdir=modules/service-account test -no-color
```

Tests use a mock provider. A project ID is an identifier, not a credential. Account creation and IAM changes remain prohibited until specifically authorized.

## Safety

Creating an account alone grants no workload access. Attach narrowly scoped IAM through a separately reviewed resource/module. Do not create service account keys; use Workload Identity Federation and short-lived credentials.
