variable "bucket_name" {
  type        = string
  description = "Name of the manually created assets bucket."

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.bucket_name))
    error_message = "bucket_name must be a valid 3-63 character S3 bucket name."
  }
}

variable "create_bucket" {
  type        = bool
  description = "Must remain false; assets buckets are created manually because the lab SCP blocks bucket resource management."
  default     = false

  validation {
    condition     = var.create_bucket == false
    error_message = "create_bucket must be false; create the bucket manually with the AWS CLI."
  }
}

variable "log_expiration_days" {
  type        = number
  description = "Days after which objects under logs/ expire."
  default     = 90

  validation {
    condition     = var.log_expiration_days > 0
    error_message = "log_expiration_days must be greater than zero."
  }
}

variable "noncurrent_expiration_days" {
  type        = number
  description = "Days before noncurrent object versions expire."
  default     = 30

  validation {
    condition     = var.noncurrent_expiration_days > 0
    error_message = "noncurrent_expiration_days must be greater than zero."
  }
}

variable "abort_multipart_days" {
  type        = number
  description = "Days before incomplete multipart uploads are aborted."
  default     = 7

  validation {
    condition     = var.abort_multipart_days > 0
    error_message = "abort_multipart_days must be greater than zero."
  }
}
