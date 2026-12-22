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

variable "folder_id" {
  description = "Folder id."
  type        = string
}

variable "billing_account" {
  description = "Billing account."
  type        = string
}
