variable "name_prefix" {
  type        = string
  description = "Naming prefix: <project>-<environment>."
}

variable "environment" {
  type        = string
  description = "Environment name displayed on the demo page."
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type."
  default     = "t3.micro"
}

variable "min_size" {
  type        = number
  description = "Minimum number of instances."

  validation {
    condition     = var.min_size >= 2
    error_message = "min_size must be at least 2 to survive the loss of one instance."
  }
}

variable "max_size" {
  type        = number
  description = "Maximum number of instances."

  validation {
    condition     = var.max_size >= var.min_size
    error_message = "max_size must be greater than or equal to min_size."
  }
}

variable "desired_capacity" {
  type        = number
  description = "Desired number of instances (null = min_size)."
  default     = null
}

variable "subnet_ids" {
  type        = list(string)
  description = "Private application subnets (one per AZ)."
}

variable "app_sg_id" {
  type        = string
  description = "Security group of the instances."
}

variable "instance_profile_name" {
  type        = string
  description = "IAM instance profile for the instances."
}

variable "target_group_arn" {
  type        = string
  description = "Target group the ASG registers instances in."
}

variable "cpu_target_percent" {
  type        = number
  description = "Target average CPU used by the scaling policy."
  default     = 50
}
