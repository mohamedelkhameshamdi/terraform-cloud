variable "aws_region" {
  type        = string
  description = "AWS deployment region."
  default     = "eu-west-3"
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
}

variable "max_size" {
  type        = number
  description = "Maximum number of instances."
  default     = 4
}

variable "desired_capacity" {
  type        = number
  description = "Desired number of instances (null = min_size). Change temporarily to test Auto Scaling."
  default     = null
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

variable "force_destroy_bucket" {
  type        = bool
  description = "Allow destroying the S3 bucket with its content."
  default     = true
}

variable "certificate_arn" {
  type        = string
  description = "Optional ACM certificate ARN to enable HTTPS on the ALB."
  default     = ""
}
