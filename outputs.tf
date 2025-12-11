output "connection_name" {
  value = google_sql_database_instance.master.connection_name
}

output "public_ip" {
  value = google_sql_database_instance.master.public_ip_address
}
