# gemini

Enables Vertex AI and grants explicit principals Vertex AI User for Gemini publisher model requests. Select a supported model and location in the client. Inference is billed per usage.

## Inputs

- `project_id` (`string`)
- `callers` (`set(string)`)

## Outputs

- `project_id`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
