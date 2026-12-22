variable "project_id" {
  description = "Google Cloud project ID to which additive IAM member grants apply."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.project_id))
    error_message = "project_id must be a valid 6-30 character Google Cloud project ID."
  }
}

variable "bindings" {
  description = "Map of project-level role names to explicitly enumerated principals. Grants are additive and do not replace other members."
  type        = map(set(string))

  validation {
    condition = length(var.bindings) > 0 && alltrue([
      for role, members in var.bindings : can(regex("^(roles/[A-Za-z0-9.]+|projects/[a-z0-9-]+/roles/[A-Za-z0-9.]+)$", role)) && length(members) > 0
    ])
    error_message = "bindings must contain valid project role names and at least one principal for each role."
  }

  validation {
    condition = alltrue(flatten([
      for members in values(var.bindings) : [
        for member in members :
        member != "allUsers" && member != "allAuthenticatedUsers" && (
          can(regex("^(serviceAccount|user|group|domain):[^[:space:]]+$", member)) ||
          startswith(member, "principal://") || startswith(member, "principalSet://")
        )
      ]
    ]))
    error_message = "members must be explicit service accounts, users, groups, domains, or WIF principals; public wildcard principals are rejected."
  }
}
