# network

Creates a custom VPC, one subnet, Private Google Access, flow logs and named secondary ranges. Optional Cloud NAT gives the subnet outbound internet access and incurs NAT charges. Review CIDR overlap and logging charges.

## Inputs

- `project_id` (`string`)
- `name` (`string`)
- `subnet_name` (`string`)
- `region` (`string`)
- `subnet_cidr` (`string`)
- `secondary_ranges` (`map(string)`)

- `enable_nat` (`bool`, defaults to false)

## Outputs

- `network_id`
- `subnet_id`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
