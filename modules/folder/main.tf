resource "google_folder" "this" {
  parent              = var.parent
  display_name        = var.name
  deletion_protection = true
}
