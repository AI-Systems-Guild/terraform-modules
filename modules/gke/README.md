# gke

Creates regional GKE Autopilot with private nodes and a DNS-only API endpoint. IAM and Kubernetes authorization are required. Control-plane and workload charges may apply.

## Inputs

- `project_id` (`string`)
- `region` (`string`)
- `name` (`string`)
- `network_id` (`string`)
- `subnet_id` (`string`)
- `pods_range` (`string`)
- `services_range` (`string`)

- `node_service_account` (`string`)

## Outputs

- `name`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
