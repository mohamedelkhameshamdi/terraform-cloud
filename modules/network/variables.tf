variable "name_prefix" {
  type        = string
  description = "Naming prefix: <project>-<environment>."
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block of the VPC."

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "azs" {
  type        = list(string)
  description = "Availability zones to use (at least two)."

  validation {
    condition     = length(var.azs) >= 2
    error_message = "At least two availability zones are required."
  }
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs of the public subnets (one per AZ)."

  validation {
    condition     = length(var.public_subnet_cidrs) == 2 && alltrue([for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr))])
    error_message = "Exactly two valid public subnet CIDRs are required."
  }
}

variable "app_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs of the private application subnets (one per AZ)."

  validation {
    condition     = length(var.app_subnet_cidrs) == 2 && alltrue([for cidr in var.app_subnet_cidrs : can(cidrnetmask(cidr))])
    error_message = "Exactly two valid application subnet CIDRs are required."
  }
}

variable "db_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs of the private database subnets (one per AZ)."

  validation {
    condition     = length(var.db_subnet_cidrs) == 2 && alltrue([for cidr in var.db_subnet_cidrs : can(cidrnetmask(cidr))])
    error_message = "Exactly two valid database subnet CIDRs are required."
  }
}

variable "enable_nat_gateway" {
  type        = bool
  description = "Create a single NAT Gateway for outbound traffic of the private app subnets (billed hourly)."
  default     = true
}
