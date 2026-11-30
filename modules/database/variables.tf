variable "name_prefix" {
  type        = string
  description = "Naming prefix: <project>-<environment>."
}

variable "db_subnet_ids" {
  type        = list(string)
  description = "Private database subnets (at least two AZs)."

  validation {
    condition     = length(var.db_subnet_ids) >= 2
    error_message = "The DB subnet group requires subnets in at least two availability zones."
  }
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
  description = "Master username."
  default     = "dbadmin"
}

variable "db_password" {
  type        = string
  description = "Master password supplied through TF_VAR_db_password."
  sensitive   = true

  validation {
    condition     = length(var.db_password) >= 8 && length(var.db_password) <= 41
    error_message = "db_password must be between 8 and 41 characters."
  }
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
