# project

Creates a billed project without a default VPC. Configures project-wide Data Access audit logging. This module owns the allServices audit configuration. Review log volume and costs. Requires Project Creator on the folder and Billing Account User on the billing account.

## Inputs

- `project_id` (`string`)
- `name` (`string`)
- `folder_id` (`string`)
- `billing_account` (`string`)

## Outputs

- `project_id`
- `number`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
