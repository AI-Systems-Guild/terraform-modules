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

variable "subnet_id" {
  description = "Subnet id."
  type        = string
}

variable "pods_range" {
  description = "Pods range."
  type        = string
}

variable "services_range" {
  description = "Services range."
  type        = string
}

variable "node_service_account" {
  description = "Dedicated service account email with the Kubernetes Engine Default Node Service Account role."
  type        = string

  validation {
    condition     = can(regex("^[^@]+@[^@]+[.]iam[.]gserviceaccount[.]com$", var.node_service_account))
    error_message = "Supply a dedicated IAM service account email."
  }
}
