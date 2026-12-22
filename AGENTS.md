# Terraform Modules Repository Guidance

- Inspect existing module interfaces and history before edits; keep each module independently usable and avoid unnecessary abstractions.
- Use a feature branch and PR. Include `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`, README, example, and tests where practical.
- Validate identifiers and collections. Do not hardcode project IDs, credentials, regions, or billing accounts.
- Use additive IAM member resources by default; avoid authoritative policies and public wildcard principals. Explain IAM scope and privilege tradeoffs.
- Never create service-account keys. Keep WIF trust conditions explicit and narrowly scoped.
- Lock Terraform/provider versions in root examples and CI test roots. Use the official Terraform Registry. The HashiCorp security bulletin currently advises pinned provider dependencies and pausing automated upgrades; re-read it before updating HashiCorp releases.
- Run fmt, backend-free init with lockfile readonly, validate, mock-provider tests, Checkov/static scan, and examples. These checks must not access live GCP.
- Never run apply/destroy, enable APIs, mutate IAM, create resources, or create billing without explicit approval.
- Document inputs, outputs, required permissions, dependencies, approximate costs, destruction behavior, validation commands, and live-cloud limitations.
