variable "aws_region" {
  type        = string
  description = "AWS region of the state bucket."
  default     = "eu-west-3"
}

variable "project_name" {
  type        = string
  description = "Project prefix used in tags."
  default     = "cloud5"
}

variable "owner" {
  type        = string
  description = "Owner tag value."
  default     = "hamdi"
}

variable "state_bucket_name" {
  type        = string
  description = "Globally unique name of the S3 bucket holding the Terraform state."

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{2,62}$", var.state_bucket_name))
    error_message = "state_bucket_name must be 3-63 chars: lowercase letters, digits, dots and hyphens."
  }
}
