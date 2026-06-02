variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "database_version" {
  type = string
}

variable "edition" {
  type = string
}

variable "tier" {
  type = string
}

variable "database_name" {
  type = string
}

variable "db_user" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "network_id" {
  type = string
}

variable "authorized_db_ip" {
  type = string
}

variable "labels" {
  type    = map(string)
  default = {}
}