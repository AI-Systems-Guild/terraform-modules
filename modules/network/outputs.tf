output "network_id" {
  description = "Network id."
  value       = google_compute_network.this.id
}

output "subnet_id" {
  description = "Subnet id."
  value       = google_compute_subnetwork.this.id
}
