# cloud-scheduler

Creates a scheduled Pub/Sub publisher. Start paused and enable it after the subscriber is ready. The Cloud Scheduler managed service agent needs its standard service-agent role.

## Inputs

- `project_id` (`string`)
- `region` (`string`)
- `name` (`string`)
- `schedule` (`string`)
- `time_zone` (`string`)
- `paused` (`bool`)
- `topic_id` (`string`)
- `message` (`string`)

## Outputs

- `name`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
