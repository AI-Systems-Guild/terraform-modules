# connectivity-hub

Creates an NCC hub and global VPC spokes in the same project. Review advertised routes and NCC data transfer and spoke charges.

## Inputs

- `project_id` (`string`)
- `name` (`string`)
- `spokes` (`map(string)`)

## Outputs

- `id`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
