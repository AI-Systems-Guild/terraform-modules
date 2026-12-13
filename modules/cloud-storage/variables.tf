variable "project_id" {
  description = "Existing GCP project that owns the bucket."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.project_id))
    error_message = "project_id must be a valid 6-30 character Google Cloud project ID."
  }
}

variable "name" {
  description = "Globally unique bucket name; provide the approved, verified name at deployment time."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.name)) && can(regex("[a-z]", var.name)) && !startswith(var.name, "goog") && !strcontains(var.name, "google")
    error_message = "name must be 3-63 lowercase letters, digits, or hyphens, include a letter, and avoid Google's reserved prefixes/names."
  }
}

variable "location" {
  description = "Approved GCS location (region, dual-region, or multi-region). Confirm data residency and cost before use."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9-]+$", var.location))
    error_message = "location must be a valid-looking Google Cloud location identifier."
  }
}

variable "storage_class" {
  description = "Object storage class. STANDARD is the default; review access frequency and retrieval costs before changing it."
  type        = string
  default     = "STANDARD"

  validation {
    condition     = contains(["STANDARD", "NEARLINE", "COLDLINE", "ARCHIVE"], var.storage_class)
    error_message = "storage_class must be STANDARD, NEARLINE, COLDLINE, or ARCHIVE."
  }
}

variable "versioning_enabled" {
  description = "Enable object versioning to protect against overwrite/deletion; versions continue to incur storage charges until lifecycle-managed."
  type        = bool
  default     = true
}

variable "labels" {
  description = "Non-sensitive billing and ownership labels. Do not put personal data or secrets in labels."
  type        = map(string)
  default     = {}
}
