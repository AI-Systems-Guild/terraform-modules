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

variable "spokes" {
  description = "Spokes."
  type        = map(string)
}
