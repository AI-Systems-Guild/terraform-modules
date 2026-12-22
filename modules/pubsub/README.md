# pubsub

Creates a regional-storage-policy topic and pull subscription with one-day retention. Grant publishers and subscribers separately. Operations and data charges may apply.

## Inputs

- `project_id` (`string`)
- `name` (`string`)
- `subscription_name` (`string`)
- `storage_regions` (`list(string)`)

## Outputs

- `topic_id`
- `subscription_id`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
