output "connection_name" {
  description = "Connection name."
  value       = google_sql_database_instance.this.connection_name
}

output "private_ip" {
  description = "Private ip."
  value       = google_sql_database_instance.this.private_ip_address
}
