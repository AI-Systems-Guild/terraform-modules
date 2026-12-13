variable "project_id" {
  description = "Verified existing project ID; do not guess this value."
  type        = string
}

variable "bucket_name" {
  description = "Approved globally unique bucket name selected after account onboarding."
  type        = string
}

variable "region" {
  description = "Approved data residency location selected after account onboarding."
  type        = string
}

variable "environment" {
  description = "Environment label such as dev or sandbox."
  type        = string
}
