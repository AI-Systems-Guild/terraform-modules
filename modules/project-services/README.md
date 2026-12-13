# project-services Terraform module

Enables only the Google APIs explicitly supplied by the caller in one project. It does not create a project, select APIs automatically, configure authentication, or deploy workloads.

## Requirements

- Terraform 1.7 or later, below 2.0.
- Google provider 8.12 or later, below 9.0. The example root pins 8.12.0 and commits its lock file. Provider 8.12.0 was the latest listed release at initial implementation and was published before the December 2026 HashiCorp security incident. Keep the lockfile committed and review vendor advisories before changing versions.
- An authenticated principal with permission to manage Service Usage would be needed for a real apply. This repository work does not authenticate to GCP or enable APIs.

## Example

```hcl
module "project_services" {
  source = "../../modules/project-services"

  project_id = var.project_id
  services = [
    "artifactregistry.googleapis.com",
    "run.googleapis.com",
  ]
}
```

`project_id` is required. `services` must be a non-empty set of Google API service names. `disable_on_destroy` defaults to `false` so destroying a module instance does not disable APIs that may be shared by another workload. Set it to `true` only after reviewing ownership and dependencies. `disable_dependent_services` is also false by default.

## Inputs and outputs

| Name | Type | Default | Description |
|---|---|---|---|
| project_id | string | required | Valid Google Cloud project ID |
| services | set(string) | required | Explicit `*.googleapis.com` services; must be non-empty |
| disable_on_destroy | bool | false | Whether destroy disables each API |
| disable_dependent_services | bool | false | Whether service manager may disable dependent APIs on disable |

Outputs are `project_id`, sorted `enabled_services`, and `service_resource_ids`.

## Local validation (no GCP access)

From repository root:

```sh
terraform -chdir=modules/project-services fmt -check -recursive
terraform -chdir=modules/project-services init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/project-services validate -no-color
terraform -chdir=modules/project-services test -no-color
terraform -chdir=examples/project-services init -backend=false -input=false -lockfile=readonly
terraform -chdir=examples/project-services validate -no-color
```

The tests use Terraform's mock provider and make no API calls. `validate` checks configuration structure only; it does not prove that the named project or APIs exist.

## Cost, dependencies, and safety

Enabling an API itself generally does not incur a charge, but subsequent API use can. Service Usage permission is required for a real apply. Disabling APIs may interrupt other workloads, so destroy is opt-in and should be reviewed against actual project ownership. No live-project validation has been performed.
