# Cloud Storage bucket module

Creates a private Cloud Storage bucket with uniform bucket-level access, enforced public access prevention, object versioning enabled by default, and `force_destroy = false`. It does not grant IAM access; compose it with separately reviewed additive IAM bindings for specific principals. Access audit logging belongs in the project-wide Cloud Audit Logs configuration, not a per-bucket legacy usage-log destination. Google documents Cloud Audit Logs for Cloud Storage ([Cloud Storage audit logging](https://docs.cloud.google.com/storage/docs/audit-logging)); legacy usage logs need a separate same-location log bucket and incur storage charges ([usage and storage logs](https://docs.cloud.google.com/storage/docs/access-logs)). The cloud-foundation audit configuration is not implemented yet. Treat it as a prerequisite before using this module for sensitive data or production workloads; the bucket module alone does not provide access audit coverage.

## Requirements and interface

Terraform 1.7 or later (below 2.0), Google provider 8.12 or later (below 9.0), and `storage.googleapis.com` enabled in the project. The project-services module can enable the API. Inputs require an existing project ID, globally unique bucket name, and approved location. Storage class defaults to `STANDARD`; labels default to an empty map. Object versioning defaults to enabled.

Choose a location based on residency, latency, availability, and price. Bucket names are globally visible; do not include secrets or personal data. Bucket creation and object storage can incur charges. Version history accumulates storage use; define and review lifecycle cleanup based on recovery requirements and retention obligations before uploading valuable data. This module intentionally has no lifecycle deletion rule or force-delete switch.

## Example

```hcl
module "experiment_data" {
  source = "../../modules/cloud-storage"

  project_id = var.project_id
  name       = var.bucket_name
  location   = var.region
  labels = {
    environment = "sandbox"
    owner       = "ai-systems-guild"
  }
}
```

Use a different verified bucket name per account/project, selected after onboarding. The sample name in tests is illustrative only. Add narrow object-level access through a separately reviewed IAM module; never use `allUsers` or `allAuthenticatedUsers`.

## Lifecycle and validation

`force_destroy` is hardcoded false, so destroy cannot remove a non-empty bucket. Destroying an empty bucket removes it; confirm retention and recovery needs before any destroy. Object versions can be deleted only through explicit lifecycle or approved deletion operations.

```sh
terraform -chdir=modules/cloud-storage init -backend=false -input=false -lockfile=readonly
terraform -chdir=modules/cloud-storage validate -no-color
terraform -chdir=modules/cloud-storage test -no-color
```

Tests use a mocked Google provider and make no cloud calls. No real GCP bucket, storage cost, retention policy, or IAM behavior has been tested.
