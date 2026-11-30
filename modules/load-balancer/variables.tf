variable "name_prefix" {
  type        = string
  description = "Naming prefix: <project>-<environment>."
}

variable "vpc_id" {
  type        = string
  description = "VPC of the target group."
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnets in which the ALB is placed (at least two AZs)."

  validation {
    condition     = length(var.public_subnet_ids) >= 2
    error_message = "The ALB requires public subnets in at least two availability zones."
  }
}

variable "alb_sg_id" {
  type        = string
  description = "Security group of the ALB."
}

variable "target_port" {
  type        = number
  description = "Port of the application on the instances."
  default     = 80
}

variable "health_check_path" {
  type        = string
  description = "HTTP path used by the target group health check."
  default     = "/"
}

variable "certificate_arn" {
  type        = string
  description = "Optional ACM certificate ARN. When set, an HTTPS listener is created and HTTP redirects to HTTPS."
  default     = ""
}
