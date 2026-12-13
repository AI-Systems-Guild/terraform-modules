output "binding_ids" {
  description = "Resource IDs for additive role/member grants, keyed by a JSON-encoded role and member tuple."
  value       = { for key, binding in google_project_iam_member.this : key => binding.id }
}
