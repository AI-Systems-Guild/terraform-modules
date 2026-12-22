# AI Systems Guild — Terraform Modules

Reusable, independently testable Google Cloud Terraform modules. Use the foundation root in ai-infra-lz and the three workload roots in ai-infra-code as composition examples.

## Module catalog

| Layer | Modules |
| --- | --- |
| Bootstrap | `workload-identity`, `service-account`, `cloud-storage`, `project-services` |
| Landing zone | `folder`, `project`, `network`, `iam` |
| Workloads | `gke`, `argocd`, `cloud-run`, `cloudsql`, `gemini`, `cloud-storage`, `pubsub`, `cloud-scheduler` |
| Connectivity and governance | `connectivity-hub`, `vpc-sc` |

The platform uses Vertex AI publisher models for Gemini and a dry-run VPC Service Controls perimeter. Each module README describes its inputs, outputs, and operational prerequisites. The original example roots exercise the bootstrap and IAM modules.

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
