variable "project_id" {
  description = "Google Cloud project ID in which the selected APIs will be enabled."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.project_id))
    error_message = "project_id must be 6-30 lowercase letters, digits, or hyphens; it must start with a letter and end with a letter or digit."
  }
}

variable "services" {
  description = "Set of explicit Google API service names to enable, such as run.googleapis.com."
  type        = set(string)

  validation {
    condition = length(var.services) > 0 && alltrue([
      for service in var.services : can(regex("^[a-z0-9][a-z0-9.-]*\\.googleapis\\.com$", service))
    ])
    error_message = "services must contain at least one valid *.googleapis.com API service name."
  }
}

variable "disable_on_destroy" {
  description = "Whether Terraform should disable APIs when their resources are destroyed. Defaults to false to avoid disabling shared project APIs unexpectedly."
  type        = bool
  default     = false
}

variable "disable_dependent_services" {
  description = "Whether the Google API service manager may disable dependent services when disable_on_destroy is true."
  type        = bool
  default     = false
}
