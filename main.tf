resource "random_id" "db_suffix" {
  byte_length = 4
}

resource "google_sql_database_instance" "master" {
  name             = "${var.db_instance_name_prefix}-${random_id.db_suffix.hex}"
  database_version = "MYSQL_8_0"
  region           = var.region

  settings {
    tier = "db-f1-micro"
    # Provide a public IP for simple connectivity in this lab
    ip_configuration {
      ipv4_enabled = true
      authorized_networks {
        name  = "all"
         value = "0.0.0.0/0" # WARNING: Open to the world. For lab only.
      }
    }
  }

  deletion_protection = false # For easier cleanup in labs
}

resource "google_sql_database" "database" {
  name     = "my-database"
  instance = google_sql_database_instance.master.name
}

resource "google_sql_user" "users" {
  name     = "admin"
  instance = google_sql_database_instance.master.name
  password = var.db_password
}
