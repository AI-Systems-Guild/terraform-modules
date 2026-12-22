variable "project_id" {
  description = "Project id."
  type        = string
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.project_id))
    error_message = "Invalid project id."
  }
}

variable "name" {
  description = "Name."
  type        = string
}

variable "subscription_name" {
  description = "Subscription name."
  type        = string
}

variable "storage_regions" {
  description = "Storage regions."
  type        = list(string)
}
