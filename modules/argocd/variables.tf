variable "chart_version" {
  description = "Chart version."
  type        = string
  validation {
    condition     = can(regex("^[0-9]+[.][0-9]+[.][0-9]+$", var.chart_version))
    error_message = "Invalid chart version."
  }
}
