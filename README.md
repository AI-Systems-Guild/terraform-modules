# AI Systems Guild — Terraform Modules

Reusable, independently testable Google Cloud Terraform modules. Implemented slices are `project-services`, `service-account`, additive least-privilege `iam`, GitHub Actions Workload Identity Federation, and Cloud Storage. No GCP infrastructure has been provisioned.

## Module layout

```text
modules/
├── project-services/
├── service-account/
├── iam/
├── workload-identity/
└── cloud-storage/
examples/
├── project-services/
├── platform-identities/
├── workload-identity/
└── cloud-storage/
```

Further modules are planned in small slices: Artifact Registry, Secret Manager, Cloud Run, and billing budgets. Network, Cloud SQL, Pub/Sub, GKE, GPU, and monitoring modules follow only when the first workload needs them.

All implemented modules have input validation, examples, mock-provider tests, and provider lock files. The WIF module scopes impersonation to one numeric GitHub organization and repository ID, exact ref, and protected environment. Cloud Storage enforces uniform bucket access and public access prevention, enables versioning by default, and disables force deletion. Checkov policies for the composed WIF CEL condition and project-wide Cloud Audit Logs are narrowly suppressed with documented reasons. Central audit logging belongs in cloud-foundation and is not implemented yet; do not use the bucket module for sensitive or production workloads until that prerequisite exists.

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
terraform -chdir=modules/workload-identity init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/workload-identity validate -no-color
terraform -chdir=modules/workload-identity test -no-color
terraform -chdir=examples/workload-identity init -backend=false -input=false -lockfile=readonly
terraform -chdir=examples/workload-identity validate -no-color
terraform -chdir=modules/cloud-storage init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/cloud-storage validate -no-color
terraform -chdir=modules/cloud-storage test -no-color
terraform -chdir=examples/cloud-storage init -backend=false -input=false -lockfile=readonly
terraform -chdir=examples/cloud-storage validate -no-color
```

Terraform Google provider 8.12.0 is pinned in the example lock file and module CI test lock. This exact version was published before the December 2026 HashiCorp CI incident. HashiCorp reported official Google provider release integrity verification in its [HCSEC-2026-64 update](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-11-2026/78844) and recommends lockfiles and pausing automated upgrades while the investigation continues. Re-review the advisory before dependency updates.

Formatting, init, validation, tests, and static scans do not provision cloud resources. There has been no live GCP apply or live project verification. Review the module-specific README for input behavior, costs, API dependencies, and safety notes.
