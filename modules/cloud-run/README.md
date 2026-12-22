# cloud-run

Deploys a digest-pinned image with a dedicated runtime service account. Grant invoker access separately. Select ingress explicitly and review request charges.

## Inputs

- `project_id` (`string`)
- `region` (`string`)
- `name` (`string`)
- `image` (`string`)
- `service_account` (`string`)
- `ingress` (`string`)

## Outputs

- `uri`
- `name`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
