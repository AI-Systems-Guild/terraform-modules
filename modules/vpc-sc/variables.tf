variable "access_policy" {
  description = "Access policy."
  type        = string
}

variable "name" {
  description = "Name."
  type        = string
}

variable "project_numbers" {
  description = "Project numbers."
  type        = set(string)
}

variable "restricted_services" {
  description = "Restricted services."
  type        = set(string)
}
