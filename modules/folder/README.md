# folder

Creates an organization or nested folder. Folder creation needs Resource Manager permissions on the parent.

## Inputs

- `parent` (`string`)
- `name` (`string`)

## Outputs

- `name`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
