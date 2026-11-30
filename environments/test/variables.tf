variable "aws_region" {
  type        = string
  description = "AWS deployment region."
  default     = "us-east-1"

  validation {
    condition     = var.aws_region == "us-east-1"
    error_message = "The Learner Lab supports only us-east-1."
  }
}

variable "existing_instance_profile_name" {
  type        = string
  description = "Existing EC2 instance profile; null creates a profile through the security module."
  default     = "LabInstanceProfile"
  nullable    = true
}

variable "db_password" {
  type        = string
  description = "RDS master password supplied via TF_VAR_db_password."
  sensitive   = true

  validation {
    condition     = length(var.db_password) >= 8 && length(var.db_password) <= 41
    error_message = "db_password must be between 8 and 41 characters."
  }
}

variable "environment" {
  type        = string
  description = "Environment name (dev, test or prod)."
  default     = "test"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "environment must be dev, test or prod."
  }
}

variable "project_name" {
  type        = string
  description = "Project prefix used for naming."
  default     = "cloud5"
}

variable "owner" {
  type        = string
  description = "Value of the Owner tag."
  default     = "hamdi"
}

variable "vpc_cidr" {
  type        = string
  description = "Main CIDR block of the VPC."
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type of the application servers."
  default     = "t3.micro"
}

variable "min_size" {
  type        = number
  description = "Minimum number of instances."
  default     = 2

  validation {
    condition     = var.min_size >= 2 && var.min_size <= 4
    error_message = "min_size must be between 2 and 4 in the Learner Lab."
  }
}

variable "max_size" {
  type        = number
  description = "Maximum number of instances."
  default     = 4

  validation {
    condition     = var.max_size >= var.min_size && var.max_size <= 4
    error_message = "max_size must be at least min_size and at most 4."
  }
}

variable "desired_capacity" {
  type        = number
  description = "Desired number of instances (null = min_size). Change temporarily to test Auto Scaling."
  default     = null

  validation {
    condition     = var.desired_capacity == null || (var.desired_capacity >= var.min_size && var.desired_capacity <= var.max_size)
    error_message = "desired_capacity must be null or between min_size and max_size."
  }
}

variable "db_instance_class" {
  type        = string
  description = "RDS instance class."
  default     = "db.t3.micro"
}

variable "db_multi_az" {
  type        = bool
  description = "Enable RDS Multi-AZ."
  default     = false
}

variable "db_backup_retention_period" {
  type        = number
  description = "Days of RDS automated backups."
  default     = 1
}

variable "db_deletion_protection" {
  type        = bool
  description = "Protect RDS against deletion."
  default     = false
}

variable "db_skip_final_snapshot" {
  type        = bool
  description = "Skip the final RDS snapshot on destroy."
  default     = true
}

variable "enable_nat_gateway" {
  type        = bool
  description = "Create the NAT Gateway for private instances (billed hourly)."
  default     = true
}

variable "certificate_arn" {
  type        = string
  description = "Optional ACM certificate ARN to enable HTTPS on the ALB."
  default     = ""
}
