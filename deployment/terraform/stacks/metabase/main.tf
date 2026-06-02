locals {
  name_prefix = "${var.client_name}-${var.environment}"

  labels = {
    client      = var.client_name
    environment = var.environment
    managed_by  = "terraform"
    app         = "metabase"
  }
}

resource "google_project_service" "required" {
  for_each = toset([
    "run.googleapis.com",
    "sqladmin.googleapis.com",
    "compute.googleapis.com",
    "servicenetworking.googleapis.com",
    "secretmanager.googleapis.com",
    "iam.googleapis.com",
  ])

  project            = var.project_id
  service            = each.value
  disable_on_destroy = false
}

module "network" {
  source = "../../modules/network"

  project_id                          = var.project_id
  region                              = var.region
  name_prefix                         = local.name_prefix
  network_name                        = "${local.name_prefix}-${var.network_name}"
  subnet_name                         = "${local.name_prefix}-${var.subnet_name}"
  subnet_cidr                         = var.subnet_cidr
  private_services_cidr_prefix_length = var.private_services_cidr_prefix_length

  depends_on = [
    google_project_service.required
  ]
}

module "iam" {
  source      = "../../modules/iam"
  project_id  = var.project_id
  name_prefix = local.name_prefix
}

module "cloudsql_postgres" {
  source = "../../modules/cloudsql_postgres"

  project_id       = var.project_id
  region           = var.region
  instance_name    = var.cloudsql_instance_name
  database_version = var.cloudsql_database_version
  edition          = var.cloudsql_edition
  tier             = var.cloudsql_tier

  database_name = var.metabase_db_name
  db_user       = var.metabase_db_user
  db_password   = var.metabase_db_password

  network_id       = module.network.network_id
  authorized_db_ip = var.authorized_db_ip

  labels = local.labels

  depends_on = [
    module.network
  ]
}

module "metabase_cloud_run" {
  source = "../../modules/metabase_cloud_run"

  project_id            = var.project_id
  region                = var.region
  name                  = "${local.name_prefix}-metabase"
  service_account_email = module.iam.metabase_sa_email

  image          = var.metabase_image
  container_port = var.metabase_port

  min_instances = var.metabase_min_instances
  max_instances = var.metabase_max_instances
  cpu           = var.metabase_cpu
  memory        = var.metabase_memory

  network_id = module.network.network_id
  subnet_id  = module.network.subnet_id

  db_name     = var.metabase_db_name
  db_user     = var.metabase_db_user
  db_password = var.metabase_db_password
  db_host     = module.cloudsql_postgres.private_ip_address
  db_port     = 5432
  vpc_egress  = var.metabase_vpc_egress

  labels = local.labels

  depends_on = [
    module.cloudsql_postgres
  ]
}