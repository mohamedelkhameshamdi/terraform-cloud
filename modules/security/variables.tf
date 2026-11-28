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
