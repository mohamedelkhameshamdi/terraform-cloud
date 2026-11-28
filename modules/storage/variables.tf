variable "name_prefix" {
  type        = string
  description = "Naming prefix: <project>-<environment>."
}

variable "force_destroy" {
  type        = bool
  description = "Allow destroying the bucket even if it contains objects (true for dev/test)."
  default     = false
}

variable "log_expiration_days" {
  type        = number
  description = "Days after which objects under logs/ expire."
  default     = 90
}
