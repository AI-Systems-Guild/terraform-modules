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

variable "subnet_name" {
  description = "Subnet name."
  type        = string
}

variable "region" {
  description = "Region."
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet cidr."
  type        = string
  validation {
    condition     = can(cidrnetmask(var.subnet_cidr))
    error_message = "Invalid subnet cidr."
  }
}

variable "secondary_ranges" {
  description = "Secondary ranges."
  type        = map(string)
}

variable "enable_nat" {
  description = "Enable Cloud NAT for this subnet and its secondary ranges."
  type        = bool
  default     = false
}
