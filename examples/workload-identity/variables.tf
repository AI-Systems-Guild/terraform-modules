variable "project_id" {
  description = "Existing project ID. Do not set a guessed value; provide it only after account onboarding."
  type        = string
}

variable "github_owner_id" {
  description = "Verified numeric GitHub organization ID."
  type        = string
}

variable "github_repository_id" {
  description = "Verified numeric repository ID of the application repository."
  type        = string
}
