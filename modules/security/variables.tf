variable "name_prefix" {
  type        = string
  description = "Naming prefix: <project>-<environment>."
}

variable "vpc_id" {
  type        = string
  description = "VPC in which the security groups are created."
}

variable "app_port" {
  type        = number
  description = "Port on which application instances receive traffic from the ALB."
  default     = 80
}

variable "db_port" {
  type        = number
  description = "Database port (3306 for MySQL)."
  default     = 3306
}

variable "s3_bucket_arn" {
  type        = string
  description = "ARN of the assets bucket the instances may read/write (least privilege)."
}

variable "existing_instance_profile_name" {
  type        = string
  description = "Use an existing instance profile; null creates a least-privilege profile."
  default     = "LabInstanceProfile"
  nullable    = true

  validation {
    condition     = var.existing_instance_profile_name == null || length(trimspace(var.existing_instance_profile_name)) > 0
    error_message = "existing_instance_profile_name must be null or a non-empty profile name."
  }
}
