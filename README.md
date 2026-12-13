# AI Systems Guild — Terraform Modules

Reusable, independently testable Google Cloud Terraform modules. The first slice implements `project-services`, `service-account`, and additive least-privilege `iam` modules with mock-provider tests and examples. No GCP infrastructure has been provisioned.

## Module layout

```text
modules/project-services/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── README.md
└── tests/project_services.tftest.hcl
examples/project-services/
modules/service-account/
modules/iam/
examples/platform-identities/
```

Further modules are planned in small slices: service accounts, least-privilege IAM, Workload Identity Federation, Cloud Storage, Artifact Registry, Secret Manager, Cloud Run, and billing budgets. Network, Cloud SQL, Pub/Sub, GKE, GPU, and monitoring modules follow only when the first workload needs them.

The first three implemented modules now are `project-services`, `service-account`, and `iam`, each with input validation, an example or composition example, a local mock-provider test, and a pinned provider lock file for local testing.

## Validation

```sh
terraform -chdir=modules/project-services fmt -check -recursive
terraform -chdir=modules/project-services init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/project-services validate -no-color
terraform -chdir=modules/project-services test -no-color
terraform -chdir=examples/project-services init -backend=false -input=false -lockfile=readonly
terraform -chdir=examples/project-services validate -no-color
terraform -chdir=examples/platform-identities init -backend=false -input=false -lockfile=readonly
terraform -chdir=examples/platform-identities validate -no-color
terraform -chdir=modules/service-account init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/service-account validate -no-color
terraform -chdir=modules/service-account test -no-color
terraform -chdir=modules/iam init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/iam validate -no-color
terraform -chdir=modules/iam test -no-color
```

Terraform Google provider 8.12.0 is pinned in the example lock file and module CI test lock. This exact version was published before the December 2026 HashiCorp CI incident. HashiCorp reported official Google provider release integrity verification in its [HCSEC-2026-64 update](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-11-2026/78844) and recommends lockfiles and pausing automated upgrades while the investigation continues. Re-review the advisory before dependency updates.

Formatting, init, validation, tests, and static scans do not provision cloud resources. There has been no live GCP apply or live project verification. Review the module-specific README for input behavior, costs, API dependencies, and safety notes.
