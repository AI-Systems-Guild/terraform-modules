# argocd

Installs the Argo CD Helm chart with a ClusterIP service. Requires an authenticated Helm provider and permissions to create the chart’s cluster-scoped resources. Review the exact chart version and its images before applying.

## Inputs

- `chart_version` (`string`)

## Outputs

- `namespace`

See the matching platform root in ai-infra-lz or ai-infra-code for a composition example, API dependencies and teardown order. Run `terraform init -backend=false -lockfile=readonly` and `terraform validate` in this directory. These checks require no cloud credentials.
