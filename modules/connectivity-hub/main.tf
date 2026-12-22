resource "google_network_connectivity_hub" "this" {
  project = var.project_id
  name    = var.name
}

resource "google_network_connectivity_spoke" "vpc" {
  for_each = var.spokes
  project  = var.project_id
  name     = each.key
  location = "global"
  hub      = google_network_connectivity_hub.this.id

  linked_vpc_network {
    uri = each.value
  }
}
