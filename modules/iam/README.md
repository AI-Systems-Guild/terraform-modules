# iam Terraform module

Adds explicit project-level IAM role/member grants using `google_project_iam_member`. This additive resource does not replace other members or manage an authoritative full policy. The module rejects `allUsers` and `allAuthenticatedUsers` and requires explicit principal strings.

## Requirements and interface

Terraform 1.7 or later, below 2.0; Google provider 8.12 or later, below 9.0. Inputs: valid `project_id` and a non-empty map of role names to non-empty principal sets. Roles may be predefined (`roles/...`) or project custom roles (`projects/<id>/roles/...`). Accepted member forms are service account, user, group, domain, `principal://`, or `principalSet://` identities. Output `binding_ids` is keyed by JSON-encoded role/member tuples.

## Example

```hcl
module "runtime_iam" {
  source = "../../modules/iam"

  project_id = var.project_id
  bindings = {
    "roles/run.invoker" = [
      "serviceAccount:${module.runtime_identity.email}",
    ]
  }
}
```

The example role is only illustrative: project-level `roles/run.invoker` grants broad invocation scope. Prefer resource-level IAM on a specific Cloud Run service when the application boundary is known. Review every role's permissions and scope before apply.

## Validation

```sh
terraform -chdir=modules/iam init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/iam validate -no-color
terraform -chdir=modules/iam test -no-color
```

Tests use Terraform's mock provider and make no IAM changes. No live project has been tested. IAM changes require separate explicit authorization.
