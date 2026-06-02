output "metabase_url" {
  value       = module.metabase_cloud_run.service_url
  description = "Public Cloud Run URL for Metabase."
}

output "cloudsql_private_ip" {
  value       = module.cloudsql_postgres.private_ip_address
  description = "Private IP used by Metabase to connect to Cloud SQL."
}

output "cloudsql_public_ip" {
  value       = module.cloudsql_postgres.public_ip_address
  description = "Public IP of Cloud SQL, restricted by authorized networks."
}

output "metabase_static_egress_ip" {
  value       = module.network.nat_static_ip
  description = "Static outbound IP to whitelist in Azure SQL Server."
}