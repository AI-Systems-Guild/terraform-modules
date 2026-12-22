# cloudsql

Creates a zonal private PostgreSQL instance with private services access, backups and IAM database authentication support. Instance, storage and backup costs apply. Use one PSA owner per VPC. Create database users separately.

## Inputs

- `project_id` (`string`)
- `region` (`string`)
- `name` (`string`)
- `network_id` (`string`)
- `tier` (`string`)
- `database_name` (`string`)

## Outputs

- `connection_name`
- `private_ip`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
