variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region"
  type        = string
  default     = "us-central1"
}

variable "db_instance_name_prefix" {
  description = "Prefix for the DB instance name"
  type        = string
  default     = "learning-sql"
}

variable "db_password" {
  description = "The password for the DB user"
  type        = string
  sensitive   = true
}
