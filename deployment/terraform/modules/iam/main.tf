resource "google_service_account" "metabase" {
  project      = var.project_id
  account_id   = "sa-${var.name_prefix}-metabase"
  display_name = "Metabase Cloud Run SA - ${var.name_prefix}"
}