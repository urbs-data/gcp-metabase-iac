variable "project_id" {
  type        = string
  description = "GCP project ID."
}

variable "region" {
  type        = string
  description = "GCP region."
}

variable "environment" {
  type        = string
  description = "Environment name, for example dev, staging or prod."
}

variable "client_name" {
  type        = string
  description = "Client identifier used in resource names."
}

variable "network_name" {
  type        = string
  default     = "main"
  description = "VPC network name."
}

variable "subnet_name" {
  type        = string
  default     = "main"
  description = "Subnet name."
}

variable "subnet_cidr" {
  type        = string
  default     = "10.10.0.0/24"
  description = "CIDR range for the Cloud Run subnet."
}

variable "private_services_cidr_prefix_length" {
  type        = number
  default     = 16
  description = "Prefix length for Cloud SQL private services access."
}

variable "cloudsql_instance_name" {
  type        = string
  description = "Cloud SQL instance name."
}

variable "cloudsql_database_version" {
  type        = string
  default     = "POSTGRES_18"
  description = "Cloud SQL PostgreSQL version."
}

variable "cloudsql_edition" {
  type        = string
  default     = "ENTERPRISE"
  description = "Cloud SQL edition."
}

variable "cloudsql_tier" {
  type        = string
  default     = "db-f1-micro"
  description = "Cloud SQL machine tier."
}

variable "metabase_db_name" {
  type        = string
  default     = "metabaseappdb"
  description = "Metabase application database name."
}

variable "metabase_db_user" {
  type        = string
  default     = "MetabaseAdmin"
  description = "Metabase database user."
}

variable "metabase_db_password" {
  type        = string
  sensitive   = true
  description = "Metabase database password."
}

variable "authorized_db_ip" {
  type        = string
  description = "External IP allowed to connect to Cloud SQL public IP. Use CIDR format, for example 190.10.10.10/32."
}

variable "metabase_image" {
  type        = string
  default     = "metabase/metabase:v0.60.7"
  description = "Metabase Docker image."
}

variable "metabase_min_instances" {
  type        = number
  default     = 1
  description = "Minimum Cloud Run instances."
}

variable "metabase_max_instances" {
  type        = number
  default     = 3
  description = "Maximum Cloud Run instances."
}

variable "metabase_cpu" {
  type        = string
  default     = "2"
  description = "Cloud Run CPU limit."
}

variable "metabase_memory" {
  type        = string
  default     = "4Gi"
  description = "Cloud Run memory limit."
}

variable "metabase_port" {
  type        = number
  default     = 3000
  description = "Metabase container port."
}

variable "metabase_vpc_egress" {
  type        = string
  default     = "PRIVATE_RANGES_ONLY"
  description = "Cloud Run VPC egress mode. Use ALL_TRAFFIC only when all egress should use VPC/NAT."

  validation {
    condition     = contains(["PRIVATE_RANGES_ONLY", "ALL_TRAFFIC"], var.metabase_vpc_egress)
    error_message = "metabase_vpc_egress must be PRIVATE_RANGES_ONLY or ALL_TRAFFIC."
  }
}