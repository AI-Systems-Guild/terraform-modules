variable "project_id" {
  description = "Existing GCP project that owns the workload identity pool."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.project_id))
    error_message = "project_id must be a valid 6-30 character Google Cloud project ID."
  }
}

variable "pool_id" {
  description = "Workload identity pool ID."
  type        = string
  default     = "guild-github-actions"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}[a-z0-9]$", var.pool_id)) && !startswith(var.pool_id, "gcp-")
    error_message = "pool_id must be 4-32 lowercase letters, digits, or hyphens and cannot use the reserved gcp- prefix."
  }
}

variable "provider_id" {
  description = "OIDC provider ID within the workload identity pool."
  type        = string
  default     = "github-actions"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}[a-z0-9]$", var.provider_id)) && !startswith(var.provider_id, "gcp-")
    error_message = "provider_id must be 4-32 lowercase letters, digits, or hyphens and cannot use the reserved gcp- prefix."
  }
}

variable "pool_display_name" {
  description = "Human-readable workload identity pool name."
  type        = string
  default     = "AI Systems Guild GitHub Actions"

  validation {
    condition     = length(trimspace(var.pool_display_name)) > 0 && length(var.pool_display_name) <= 32
    error_message = "pool_display_name must contain 1-32 non-whitespace characters."
  }
}

variable "pool_description" {
  description = "Purpose of the workload identity pool."
  type        = string
  default     = "Federated identities for approved AI Systems Guild GitHub Actions workflows."

  validation {
    condition     = length(var.pool_description) <= 256
    error_message = "pool_description must be at most 256 characters."
  }
}

variable "provider_display_name" {
  description = "Human-readable OIDC provider name."
  type        = string
  default     = "GitHub Actions"

  validation {
    condition     = length(trimspace(var.provider_display_name)) > 0 && length(var.provider_display_name) <= 32
    error_message = "provider_display_name must contain 1-32 non-whitespace characters."
  }
}

variable "provider_description" {
  description = "Purpose of the GitHub Actions OIDC provider."
  type        = string
  default     = "Restricts federation by stable GitHub owner/repository IDs, branch ref, and protected environment."

  validation {
    condition     = length(var.provider_description) <= 256
    error_message = "provider_description must be at most 256 characters."
  }
}

variable "github_owner_id" {
  description = "Numeric immutable GitHub organization ID; obtain from the authenticated GitHub API after confirming the organization."
  type        = string

  validation {
    condition     = can(regex("^[0-9]+$", var.github_owner_id))
    error_message = "github_owner_id must be the numeric GitHub organization ID."
  }
}

variable "github_repository_id" {
  description = "Numeric immutable GitHub repository ID for the one repository allowed to impersonate this service account."
  type        = string

  validation {
    condition     = can(regex("^[0-9]+$", var.github_repository_id))
    error_message = "github_repository_id must be the numeric GitHub repository ID."
  }
}

variable "github_ref" {
  description = "Exact Git ref permitted to use the protected environment, for example refs/heads/main."
  type        = string

  validation {
    condition     = can(regex("^refs/(heads|tags)/[A-Za-z0-9._/-]+$", var.github_ref)) && !strcontains(var.github_ref, "..")
    error_message = "github_ref must be an exact branch or tag ref without consecutive dots."
  }
}

variable "github_environment" {
  description = "Exact protected GitHub environment required in the OIDC token."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9][A-Za-z0-9 _.-]{0,254}$", var.github_environment))
    error_message = "github_environment must be 1-255 characters using letters, digits, spaces, underscores, periods, or hyphens; CEL quote characters are not permitted."
  }
}

variable "service_account_email" {
  description = "Existing deployment service account that this exact repository may impersonate."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]@[a-z][a-z0-9-]{4,28}[a-z0-9]\\.iam\\.gserviceaccount\\.com$", var.service_account_email))
    error_message = "service_account_email must be a valid Google service account email."
  }
}

variable "disabled" {
  description = "Disable both pool and provider. Set true to stage configuration before enabling OIDC federation."
  type        = bool
  default     = false
}

variable "github_workflow_ref" {
  description = "Exact caller workflow path and Git ref. Omit to leave this claim unrestricted."
  type        = string
  default     = ""

  validation {
    condition     = var.github_workflow_ref == "" || can(regex("^[A-Za-z0-9_.@/-]+$", var.github_workflow_ref))
    error_message = "Supply a valid exact caller workflow path and git ref."
  }
}

variable "github_job_workflow_ref" {
  description = "Exact reusable workflow path and immutable commit SHA. Omit to leave this claim unrestricted."
  type        = string
  default     = ""

  validation {
    condition     = var.github_job_workflow_ref == "" || can(regex("^[A-Za-z0-9_./-]+@[0-9a-f]{40}$", var.github_job_workflow_ref))
    error_message = "Supply a valid exact reusable workflow path and immutable commit sha."
  }
}
