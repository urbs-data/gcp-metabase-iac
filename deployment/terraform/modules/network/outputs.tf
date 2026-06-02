output "network_id" {
  value = google_compute_network.main.id
}

output "subnet_id" {
  value = google_compute_subnetwork.main.id
}

output "private_services_connection_id" {
  value = google_service_networking_connection.private_services_access.id
}

output "nat_static_ip" {
  value = google_compute_address.nat.address
}