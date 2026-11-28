variable "name_prefix" {
  type        = string
  description = "Naming prefix: <project>-<environment>."
}

variable "db_subnet_ids" {
  type        = list(string)
  description = "Private database subnets (at least two AZs)."
}

variable "db_sg_id" {
  type        = string
  description = "Security group of the database."
}

variable "instance_class" {
  type        = string
  description = "RDS instance class."
  default     = "db.t3.micro"
}

variable "engine_version" {
  type        = string
  description = "MySQL engine version."
  default     = "8.0"
}

variable "allocated_storage" {
  type        = number
  description = "Storage in GiB."
  default     = 20
}

variable "db_name" {
  type        = string
  description = "Initial database name."
  default     = "appdb"

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9_]{0,63}$", var.db_name))
    error_message = "db_name must start with a letter and contain only letters, digits and underscores."
  }
}

variable "username" {
  type        = string
  description = "Master username. The password is generated and stored by AWS in Secrets Manager."
  default     = "dbadmin"
}

variable "multi_az" {
  type        = bool
  description = "Deploy a standby in a second AZ."
  default     = false
}

variable "backup_retention_period" {
  type        = number
  description = "Days of automated backups."
  default     = 1
}

variable "deletion_protection" {
  type        = bool
  description = "Protect the instance against deletion."
  default     = false
}

variable "skip_final_snapshot" {
  type        = bool
  description = "Skip the final snapshot on destroy (true for dev/test)."
  default     = true
}
