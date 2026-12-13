variable "project_id" {
  description = "Supply the confirmed GCP project ID after account onboarding."
  type        = string
}

variable "services" {
  description = "Explicit API services required by the application."
  type        = set(string)
  default     = ["artifactregistry.googleapis.com", "run.googleapis.com"]
}
