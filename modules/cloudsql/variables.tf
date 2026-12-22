variable "project_id" {
  description = "Project id."
  type        = string
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.project_id))
    error_message = "Invalid project id."
  }
}

variable "region" {
  description = "Region."
  type        = string
}

variable "name" {
  description = "Name."
  type        = string
}

variable "network_id" {
  description = "Network id."
  type        = string
}

variable "tier" {
  description = "Tier."
  type        = string
}

variable "database_name" {
  description = "Database name."
  type        = string
}
