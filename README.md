# Metabase on GCP with Terraform

This repository provides Terraform to deploy Metabase on Google Cloud Platform using:
- Cloud SQL for PostgreSQL (Metabase application database)
- Secret Manager (database password)
- Cloud Run (Metabase service)
- VPC network resources for private connectivity between Cloud Run and Cloud SQL

## Prerequisites

- Google Cloud project with billing enabled
- Terraform installed
- `gcloud` CLI installed and authenticated
- Permissions to manage Cloud Run, Cloud SQL, VPC, IAM, and Secret Manager

## 1) Configure your environment variables file

1. Copy the example file:

```powershell
copy deployment\terraform\envs\prod\metabase.tfvars.example deployment\terraform\envs\prod\metabase.tfvars
```

2. Update `deployment/terraform/envs/prod/metabase.tfvars` with your values:
- `project_id`, `region`, `environment`, `client_name`
- `cloudsql_instance_name`, `metabase_db_name`, `metabase_db_user`, `metabase_db_password`
- `authorized_db_ip` (CIDR allowed to connect to Cloud SQL public IP)

## 2) Initialize and validate Terraform

From `deployment/terraform/stacks/metabase`:

```powershell
terraform init `
  -backend-config="bucket=<YOUR_TERRAFORM_STATE_BUCKET>" `
  -backend-config="prefix=prod/metabase"

terraform fmt -recursive
terraform validate
```

## 3) Plan and apply

```powershell
terraform plan -var-file="../../envs/prod/metabase.tfvars"
terraform apply -var-file="../../envs/prod/metabase.tfvars"
```

## 4) Optional: force Cloud Run internet egress through VPC/NAT

By default, the stack uses:

```hcl
metabase_vpc_egress = "PRIVATE_RANGES_ONLY"
```

This keeps private-range traffic (including Cloud SQL private IP) through VPC while internet traffic can use default Cloud Run egress.

If you want all egress traffic to go through VPC/NAT, set:

```hcl
metabase_vpc_egress = "ALL_TRAFFIC"
```

Valid values:
- `PRIVATE_RANGES_ONLY` (default)
- `ALL_TRAFFIC` (optional)