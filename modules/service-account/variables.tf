variable "project_id" {
  description = "Google Cloud project ID where the service account will be created."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.project_id))
    error_message = "project_id must be a valid 6-30 character Google Cloud project ID."
  }
}

variable "account_id" {
  description = "Service account ID, excluding the project and IAM domain."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.account_id))
    error_message = "account_id must be 6-30 lowercase letters, digits, or hyphens; it must start with a letter and end with a letter or digit."
  }
}

variable "display_name" {
  description = "Human-readable name shown in Google Cloud."
  type        = string

  validation {
    condition     = length(trimspace(var.display_name)) > 0 && length(var.display_name) <= 100
    error_message = "display_name must contain 1-100 non-whitespace characters."
  }
}

variable "description" {
  description = "Purpose and owner context for the service account."
  type        = string
  default     = ""

  validation {
    condition     = length(var.description) <= 256
    error_message = "description must be at most 256 characters."
  }
}

variable "disabled" {
  description = "Create the account disabled. Keep false for normal workload identity use; disable only as an explicit response or lifecycle action."
  type        = bool
  default     = false
}
