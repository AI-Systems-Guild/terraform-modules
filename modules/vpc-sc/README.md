# vpc-sc

Creates a dry-run perimeter under an existing Access Context Manager policy. The perimeter does not enforce restrictions until a separate reviewed change defines enforced status and required access paths.

## Inputs

- `access_policy` (`string`)
- `name` (`string`)
- `project_numbers` (`set(string)`)
- `restricted_services` (`set(string)`)

## Outputs

- `name`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
