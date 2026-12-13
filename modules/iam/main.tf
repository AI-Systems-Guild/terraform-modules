locals {
  bindings = {
    for binding in flatten([
      for role, members in var.bindings : [
        for member in members : {
          key    = jsonencode([role, member])
          role   = role
          member = member
        }
      ]
    ]) : binding.key => binding
  }
}

resource "google_project_iam_member" "this" {
  for_each = local.bindings

  project = var.project_id
  role    = each.value.role
  member  = each.value.member
}
