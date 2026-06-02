resource "google_sql_database_instance" "main" {
  project          = var.project_id
  name             = var.instance_name
  region           = var.region
  database_version = var.database_version

  deletion_protection = true

  settings {
    tier    = var.tier
    edition = var.edition

    availability_type = "ZONAL"
    disk_type         = "PD_SSD"
    disk_size         = 10
    disk_autoresize   = true

    backup_configuration {
      enabled                        = true
      point_in_time_recovery_enabled = true
      start_time                     = "03:00"
    }

    ip_configuration {
      ipv4_enabled    = true
      private_network = var.network_id

      authorized_networks {
        name  = "admin-allowed-ip"
        value = var.authorized_db_ip
      }
    }

    insights_config {
      query_insights_enabled = true
    }

    user_labels = var.labels
  }
}

resource "google_sql_database" "metabase" {
  project  = var.project_id
  name     = var.database_name
  instance = google_sql_database_instance.main.name
}

resource "google_sql_user" "metabase" {
  project  = var.project_id
  name     = var.db_user
  instance = google_sql_database_instance.main.name
  password = var.db_password
}