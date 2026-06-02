output "service_name" {
  value = google_cloud_run_v2_service.metabase.name
}

output "service_url" {
  value = google_cloud_run_v2_service.metabase.uri
}

output "db_password_secret_id" {
  value = google_secret_manager_secret.db_password.secret_id
}