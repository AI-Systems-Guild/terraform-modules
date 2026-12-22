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

variable "schedule" {
  description = "Schedule."
  type        = string
}

variable "time_zone" {
  description = "Time zone."
  type        = string
}

variable "paused" {
  description = "Paused."
  type        = bool
}

variable "topic_id" {
  description = "Topic id."
  type        = string
}

variable "message" {
  description = "Message."
  type        = string
}
