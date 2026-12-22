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

variable "image" {
  description = "Image."
  type        = string
}

variable "service_account" {
  description = "Service account."
  type        = string
}

variable "ingress" {
  description = "Ingress."
  type        = string
  validation {
    condition     = contains(["INGRESS_TRAFFIC_INTERNAL_ONLY", "INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER", "INGRESS_TRAFFIC_ALL"], var.ingress)
    error_message = "Invalid ingress."
  }
}
